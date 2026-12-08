-- number of owners of each game
CREATE TEMPORARY TABLE game_owners
SELECT gameid, COUNT(playerid) AS owners
FROM player_games
GROUP BY gameid;

SELECT * FROM game_owners;

-- price and popularity, grouping games into $10 price ranges (with more than 50 games per range)
SELECT FLOOR(p.usd / 10) * 10 AS price_range_usd, COUNT(*) AS num_games, ROUND(AVG(go.owners), 0) AS avg_owners_per_game
FROM prices AS p
INNER JOIN game_owners AS go 
ON p.gameid = go.gameid
WHERE p.usd IS NOT NULL
GROUP BY price_range_usd
HAVING COUNT(*) >= 50
ORDER BY price_range_usd;

-- games with no us price (a lot of dropping and a limitation for the analysis)
SELECT COUNT(*) AS num_games, ROUND(AVG(go.owners), 0) AS avg_owners_per_game
FROM prices AS p
INNER JOIN game_owners AS go 
ON p.gameid = go.gameid
WHERE p.usd IS NULL;

-- Rockstar's games prices (February 2025 snapshot)
SELECT g.title, g.platform, p.usd, p.eur, p.gbp
FROM prices AS p
INNER JOIN games AS g 
ON p.gameid = g.gameid
WHERE p.gameid IN (7779, 5306, 492711, 167482);


-- players per country and the average number of games they own 
SELECT p.country, COUNT(DISTINCT p.playerid) AS players, ROUND(COUNT(pg.gameid) / COUNT(DISTINCT p.playerid), 1) AS games_per_player
FROM players AS p
LEFT JOIN player_games AS pg 
ON p.playerid = pg.playerid
GROUP BY p.country
ORDER BY players DESC;

-- percentage of players in each country who own GTA V fro playstation 4
SELECT p.country, COUNT(*) AS players, COUNT(pg.playerid) AS gta_v_owners, ROUND(COUNT(pg.playerid) / COUNT(*) * 100, 1) AS percentage_own_gta_v
FROM players AS p
LEFT JOIN player_games AS pg
ON p.playerid = pg.playerid 
AND pg.gameid = 7779
GROUP BY p.country
HAVING COUNT(*) >= 5000
ORDER BY percentage_own_gta_v DESC;