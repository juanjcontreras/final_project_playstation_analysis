LOAD DATA LOCAL INFILE 'C:/Users/juanj/Desktop/IronHack/Data_Analysis/Week_9/final_project_playstation_analysis/data/clean/gta_v_steam_price_changes.csv'
INTO TABLE gta_v_price_changes
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;


SELECT on_sale, COUNT(*) AS num_rows
FROM gta_v_price_changes
GROUP BY on_sale;

select * from gta_v_price_changes;