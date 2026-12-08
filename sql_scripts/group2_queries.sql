#temporary tables will be created
-- every player (multiple rows) with their games, with distinct to avoid games repetition
CREATE TEMPORARY TABLE played
SELECT DISTINCT playerid, gameid
FROM history;

select * from played;

-- dropping players we don't have trophy information about, so their games are not counted as 'not played', that leave us with 5000 players only
CREATE TEMPORARY TABLE sample_owned
SELECT pg.playerid, pg.gameid
FROM player_games AS pg
INNER JOIN (SELECT DISTINCT playerid FROM played) AS hp
ON pg.playerid = hp.playerid;

-- total of games each player has

SELECT playerid, COUNT(gameid) AS total_games
FROM sample_owned
GROUP BY playerid;

-- owned games that were actually played
SELECT COUNT(*) AS owned, COUNT(p.playerid) AS played, ROUND(COUNT(p.playerid) / COUNT(*) * 100, 1) AS percentage_played
FROM sample_owned AS so
LEFT JOIN played AS p
ON so.playerid = p.playerid 
AND so.gameid = p.gameid;

-- percentage played for each game with more than 500 owners
SELECT g.title, g.platform, COUNT(*) AS owners, COUNT(p.playerid) AS players_who_played, ROUND(COUNT(p.playerid) / COUNT(*) * 100, 1) AS percentage_played FROM sample_owned AS so
LEFT JOIN played AS p
ON so.playerid = p.playerid 
AND so.gameid = p.gameid
INNER JOIN games AS g
ON so.gameid = g.gameid
GROUP BY g.gameid, g.title, g.platform
HAVING count(*) >= 500
ORDER BY percentage_played ASC;

-- percentage played by genre (genres with more than 20 games)
SELECT gg.genres, COUNT(DISTINCT so.gameid) AS num_games, COUNT(*) AS owned, ROUND(COUNT(p.playerid) / COUNT(*) * 100, 1) AS percentage_played
FROM sample_owned AS so
LEFT JOIN played AS p
ON so.playerid = p.playerid AND so.gameid = p.gameid
INNER JOIN game_genres AS gg
ON so.gameid = gg.gameid
GROUP BY gg.genres
HAVING COUNT(DISTINCT so.gameid) >= 20
ORDER BY percentage_played DESC;

-- The same in ascending order
SELECT gg.genres, COUNT(DISTINCT so.gameid) AS num_games, COUNT(*) AS owned, ROUND(COUNT(p.playerid) / COUNT(*) * 100, 1) AS percentage_played
FROM sample_owned AS so
LEFT JOIN played AS p
ON so.playerid = p.playerid AND so.gameid = p.gameid
INNER JOIN game_genres AS gg
ON so.gameid = gg.gameid
GROUP BY gg.genres
HAVING COUNT(DISTINCT so.gameid) >= 20
ORDER BY percentage_played ASC;







