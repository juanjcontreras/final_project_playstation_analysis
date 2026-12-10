

select * from gta_v_price_changes;
CREATE TEMPORARY TABLE price_periods
SELECT change_date, discount_pct, on_sale,
LAG(change_date, 1) OVER (ORDER BY change_date DESC) AS end_date
FROM gta_v_price_changes;

select * from price_periods;

CREATE TEMPORARY TABLE sale_periods
SELECT change_date AS start_date, end_date, discount_pct,
       DATEDIFF(end_date, change_date) AS sale_days
FROM price_periods
WHERE on_sale = 'True'
AND end_date IS NOT NULL                                
AND DATEDIFF(end_date, change_date) BETWEEN 1 AND 31    -- dropping more than 1 month sale since that never really happens
AND change_date <> '2015-06-11';                        -- GTA V (base game) has never been over 60-70 usd, so this should be an error

select * from sale_periods;

SELECT COUNT(*) AS num_sales, ROUND(AVG(sale_days), 1) AS avg_days, MIN(discount_pct) AS min_discount, MAX(discount_pct) AS max_discount
FROM sale_periods;


CREATE TEMPORARY TABLE first_trophy
SELECT playerid, MIN(date_acquired) AS first_trophy
FROM history
WHERE gameid = 7779
GROUP BY playerid;

SELECT * FROM first_trophy;


CREATE TEMPORARY TABLE new_players_on_sale
SELECT s.start_date, s.sale_days, s.discount_pct, COUNT(f.playerid) AS new_players_on_sale
FROM sale_periods AS s
LEFT JOIN first_trophy AS f
ON f.first_trophy >= s.start_date
AND f.first_trophy < s.end_date
GROUP BY s.start_date, s.sale_days, s.discount_pct;

select * from new_players_on_sale;


CREATE TEMPORARY TABLE new_players_before_sale
SELECT s.start_date, COUNT(f.playerid) AS new_players_before_sale
FROM sale_periods AS s
LEFT JOIN first_trophy AS f
ON DATEDIFF(s.start_date, f.first_trophy) BETWEEN 1 AND s.sale_days
GROUP BY s.start_date;


select * from new_players_before_sale;



SELECT os.start_date, os.sale_days, os.discount_pct,
       b.new_players_before_sale, os.new_players_on_sale
FROM new_players_on_sale AS os
INNER JOIN new_players_before_sale AS b
ON os.start_date = b.start_date
ORDER BY os.start_date;


SELECT SUM(b.new_players_before_sale) AS total_before, SUM(os.new_players_on_sale) AS total_during
FROM new_players_on_sale AS os
INNER JOIN new_players_before_sale AS b
ON os.start_date = b.start_date;



SELECT os.start_date, os.sale_days, os.discount_pct,  b.new_players_before_sale, os.new_players_on_sale
FROM new_players_on_sale AS os
INNER JOIN new_players_before_sale AS b
ON os.start_date = b.start_date
ORDER BY os.start_date;

SELECT SUM(b.new_players_before_sale) AS total_before, SUM(os.new_players_on_sale) AS total_during
FROM new_players_on_sale AS os
INNER JOIN new_players_before_sale AS b
ON os.start_date = b.start_date;