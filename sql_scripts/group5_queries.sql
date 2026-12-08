
-- Players with at least 1 GTA IV trophy
SELECT COUNT(DISTINCT playerid) AS gta_iv_players
FROM history
WHERE gameid = 65;


-- Players with at least 1 DLC trophy
SELECT COUNT(DISTINCT h.playerid) AS dlc_players
FROM history AS h
INNER JOIN achievements AS a
ON h.achievementid = a.achievementid
WHERE h.gameid = 65
AND (a.title LIKE 'TLAD:%' OR a.title LIKE 'TBoGT:%');


-- Active GTA IV players per month
SELECT DATE_FORMAT(date_acquired, '%Y-%m') AS month, COUNT(DISTINCT playerid) AS active_players
FROM history
WHERE gameid = 65
AND date_acquired >= '2009-10-01'
AND date_acquired < '2011-01-01'
GROUP BY month
ORDER BY month;

-- DLC trophies per month (there are two before the release date, so they should be data errors or developers trials, they don't affect the results)

SELECT DATE_FORMAT(h.date_acquired, '%Y-%m') AS month, COUNT(*) AS dlc_trophies
FROM history AS h
INNER JOIN achievements AS a
ON h.achievementid = a.achievementid
WHERE h.gameid = 65
AND (a.title LIKE 'TLAD:%' OR a.title LIKE 'TBoGT:%')
GROUP BY month
ORDER BY month;

-- Temporary table for the 2 months after dlcs launch (April 13 to June 13 2010)
CREATE TEMPORARY TABLE dlc_launch
SELECT DISTINCT playerid
FROM history
WHERE gameid = 65
AND date_acquired >= '2010-04-13'
AND date_acquired < '2010-06-14';

-- number of player in those two months 
SELECT COUNT(*) AS window_players FROM dlc_launch;

-- players who were already playing before the DLC and continue
SELECT COUNT(*) AS still_playing
FROM dlc_launch
WHERE playerid IN (SELECT playerid FROM history WHERE gameid = 65 AND date_acquired >= '2010-01-13' AND date_acquired < '2010-04-13');

-- players whose first GTA IV trophy came in the window
SELECT COUNT(*) AS new_players
FROM dlc_launch
WHERE playerid NOT IN (SELECT playerid FROM history WHERE gameid = 65 AND date_acquired < '2010-04-13');