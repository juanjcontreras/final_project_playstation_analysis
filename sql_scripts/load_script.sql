LOAD DATA LOCAL INFILE 'C:/Users/juanj/Desktop/IronHack/Data_Analysis/Week_9/final_project_playstation_analysis/data/clean/players_clean.csv'
INTO TABLE players
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

LOAD DATA LOCAL INFILE 'C:/Users/juanj/Desktop/IronHack/Data_Analysis/Week_9/final_project_playstation_analysis/data/clean/games_clean.csv'
INTO TABLE games
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

LOAD DATA LOCAL INFILE 'C:/Users/juanj/Desktop/IronHack/Data_Analysis/Week_9/final_project_playstation_analysis/data/clean/achievements_clean.csv'
INTO TABLE achievements
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

LOAD DATA LOCAL INFILE 'C:/Users/juanj/Desktop/IronHack/Data_Analysis/Week_9/final_project_playstation_analysis/data/clean/game_genres.csv'
INTO TABLE game_genres
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;


LOAD DATA LOCAL INFILE 'C:/Users/juanj/Desktop/IronHack/Data_Analysis/Week_9/final_project_playstation_analysis/data/clean/game_languages.csv'
INTO TABLE game_languages
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;



LOAD DATA LOCAL INFILE 'C:/Users/juanj/Desktop/IronHack/Data_Analysis/Week_9/final_project_playstation_analysis/data/clean/game_publishers.csv'
INTO TABLE game_publishers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;




LOAD DATA LOCAL INFILE 'C:/Users/juanj/Desktop/IronHack/Data_Analysis/Week_9/final_project_playstation_analysis/data/clean/history_clean.csv'
INTO TABLE history
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;


LOAD DATA LOCAL INFILE 'C:/Users/juanj/Desktop/IronHack/Data_Analysis/Week_9/final_project_playstation_analysis/data/clean/player_games.csv'
INTO TABLE player_games
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;




LOAD DATA LOCAL INFILE 'C:/Users/juanj/Desktop/IronHack/Data_Analysis/Week_9/final_project_playstation_analysis/data/clean/prices_clean.csv'
INTO TABLE prices
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(gameid, @usd, @eur, @gbp, @jpy, @rub, date_acquired)
SET usd = NULLIF(@usd, ''),
    eur = NULLIF(@eur, ''),
    gbp = NULLIF(@gbp, ''),
    jpy = NULLIF(@jpy, ''),
    rub = NULLIF(@rub, '');



LOAD DATA LOCAL INFILE 'C:/Users/juanj/Desktop/IronHack/Data_Analysis/Week_9/final_project_playstation_analysis/data/clean/game_developers.csv'
INTO TABLE game_developers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;