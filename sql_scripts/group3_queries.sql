
-- Getting players' first and last trophy to see their time playing the game
CREATE TEMPORARY TABLE time_played
SELECT playerid, gameid, MIN(date_acquired) AS first_trophy, MAX(date_acquired) AS last_trophy, DATEDIFF(MAX(date_acquired), MIN(date_acquired)) AS days_active
FROM history
GROUP BY playerid, gameid;


SELECT * FROM time_played; 

-- total of players and games and the average of days active (considering if the median could be more accurate)
SELECT COUNT(*) AS player_games, ROUND(AVG(days_active), 0) AS avg_days_active
FROM time_played;

-- players and games that were still playing after 90 days
SELECT COUNT(*) AS active_after_90_days
FROM time_played
WHERE days_active >= 90;

-- active_after_90_days ('232520') divided player_games ('995079') times 100 is equal to 23.4

-- temporary table 'total' with the average days active per game
CREATE TEMPORARY TABLE total
SELECT gameid, COUNT(playerid) AS players, ROUND(AVG(days_active), 0) AS avg_days
FROM time_played
GROUP BY gameid
HAVING COUNT(*) >= 500;

select * from total;

-- temporary table 'more_than_90' with the players that were active after 90 days
CREATE TEMPORARY TABLE more_than_90
SELECT gameid, COUNT(*) AS players_90
FROM time_played
WHERE days_active >= 90
GROUP BY gameid;

select * from more_than_90;

-- top 15 games where the most players stay more than 90 days 
SELECT g.title, g.platform, t.players, t.avg_days, ROUND(m.players_90 / t.players * 100, 1) AS percentage_after_90_days
FROM total AS t
INNER JOIN more_than_90 AS m 
ON t.gameid = m.gameid
INNER JOIN games AS g 
ON t.gameid = g.gameid
ORDER BY percentage_after_90_days DESC
LIMIT 15;


-- the players dropped off after months 0,1, 2...
SELECT ROUND(days_active / 30, 0) AS months_active, COUNT(playerid) AS players
FROM time_played
WHERE gameid = 7779 -- GTA V (PS4 version since it is the one with more players in the trophy sample)
GROUP BY months_active
ORDER BY months_active
LIMIT 25;


-- GTA V trophies earned, story vs online
SELECT COUNT(*) AS story_trophies
FROM history AS h
INNER JOIN achievements AS a 
ON h.achievementid = a.achievementid
WHERE h.gameid = 7779
AND a.description NOT LIKE 'GTA Online%';

-- Online trophies
SELECT COUNT(*) AS online_trophies
FROM history AS h
INNER JOIN achievements AS a 
ON h.achievementid = a.achievementid
WHERE h.gameid = 7779
AND a.description LIKE 'GTA Online%';

-- days between first and last story mode trophy
CREATE TEMPORARY TABLE time_played_story
SELECT h.playerid, DATEDIFF(MAX(h.date_acquired), MIN(h.date_acquired)) AS days_active_story
FROM history AS h
INNER JOIN achievements AS a 
ON h.achievementid = a.achievementid
WHERE h.gameid = 7779
AND a.description NOT LIKE 'GTA Online%'
GROUP BY h.playerid;

select * from time_played_story;
------------------------------------------------------------- -- 
-- story mode drop off 
SELECT ROUND(days_active_story / 30, 0) AS months_active,  COUNT(playerid) AS dropped_players
FROM time_played_story
GROUP BY months_active
ORDER BY months_active
LIMIT 25;

-- top 10 busiest months for story trophies
SELECT DATE_FORMAT(h.date_acquired, '%Y-%m') AS month, COUNT(*) AS story_trophies
FROM history AS h
INNER JOIN achievements AS a 
ON h.achievementid = a.achievementid
WHERE h.gameid = 7779
AND a.description NOT LIKE 'GTA Online%'
GROUP BY month
ORDER BY story_trophies DESC
LIMIT 10;

-- top 10 busiest months for online trophies

SELECT DATE_FORMAT(h.date_acquired, '%Y-%m') AS month, COUNT(*) AS online_trophies
FROM history AS h
INNER JOIN achievements AS a 
ON h.achievementid = a.achievementid
WHERE h.gameid = 7779
AND a.description LIKE 'GTA Online%'
GROUP BY month
ORDER BY online_trophies DESC
LIMIT 10;
