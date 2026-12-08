-- the most owned games

SELECT g.title, g.platform, COUNT(pg.playerid) AS owners
FROM player_games AS pg
INNER JOIN games AS g
ON pg.gameid = g.gameid
GROUP BY g.gameid, g.title, g.platform
ORDER BY owners DESC
LIMIT 20;

-- genres ordered by owners per game

SELECT gg.genres, COUNT(DISTINCT gg.gameid) AS num_games,COUNT(pg.playerid) AS total_owners,  ROUND(COUNT(pg.playerid) / COUNT(DISTINCT gg.gameid), 0) AS owners_per_game
FROM game_genres AS gg
INNER JOIN player_games AS pg
ON gg.gameid = pg.gameid
GROUP BY gg.genres
HAVING COUNT(DISTINCT gg.gameid) >= 20
ORDER BY owners_per_game DESC;

-- Rockstar games ranking
WITH game_owners AS (
SELECT gameid, COUNT(playerid) AS owners, RANK() OVER (ORDER BY count(playerid) DESC) AS owners_rank
FROM player_games
GROUP BY gameid
)
SELECT g.title, g.platform, go.owners, go.owners_rank
FROM game_owners AS go
INNER JOIN games AS g 
ON go.gameid = g.gameid
INNER JOIN game_publishers AS gp 
ON g.gameid = gp.gameid
WHERE gp.publishers LIKE '%Rockstar%'
ORDER BY go.owners_rank asc;

-- Comparings playstation four platforms
SELECT g.platform, COUNT(DISTINCT g.gameid) AS num_games, COUNT(pg.playerid) AS total_owners
FROM games AS g
INNER JOIN player_games AS pg ON g.gameid = pg.gameid
GROUP BY g.platform
ORDER BY total_owners DESC;



