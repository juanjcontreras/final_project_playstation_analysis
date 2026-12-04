
CREATE TABLE IF NOT EXISTS `players` (
	`playerid` BIGINT NOT NULL,
	`nickname` VARCHAR(50),
	`country` VARCHAR(100),
	PRIMARY KEY(`playerid`)
);


CREATE TABLE IF NOT EXISTS `games` (
	`gameid` BIGINT NOT NULL,
	`title` VARCHAR(255),
	`platform` VARCHAR(255),
	`release_date` DATE,
	PRIMARY KEY(`gameid`)
);


CREATE TABLE IF NOT EXISTS `game_genres` (
	`gameid` BIGINT NOT NULL,
	`genres` VARCHAR(255) NOT NULL
);


CREATE TABLE IF NOT EXISTS `achievements` (
	`achievementid` VARCHAR(255) NOT NULL,
	`gameid` BIGINT NOT NULL,
	`title` VARCHAR(255) NOT NULL,
	`description` TEXT(65535),
	`rarity` VARCHAR(255),
	PRIMARY KEY(`achievementid`)
);


CREATE TABLE IF NOT EXISTS `history` (
	`playerid` BIGINT NOT NULL,
	`achievementid` VARCHAR(255) NOT NULL,
	`date_acquired` DATETIME,
	`gameid` BIGINT,
	PRIMARY KEY(`playerid`, `achievementid`)
);


CREATE TABLE IF NOT EXISTS `player_games` (
	`playerid` BIGINT NOT NULL,
	`gameid` BIGINT NOT NULL,
	PRIMARY KEY(`playerid`, `gameid`)
);


CREATE TABLE IF NOT EXISTS `prices` (
	`gameid` BIGINT NOT NULL,
	`usd` DECIMAL(10,2),
	`eur` DECIMAL(10,2),
	`gbp` DECIMAL(10,2),
	`jpy` DECIMAL(10,2),
	`rub` DECIMAL(10,2),
	`date_acquired` DATE,
	PRIMARY KEY(`gameid`)
);


CREATE TABLE IF NOT EXISTS `game_publishers` (
	`gameid` BIGINT NOT NULL,
	`publishers` VARCHAR(255) NOT NULL
);


CREATE TABLE IF NOT EXISTS `game_languages` (
	`gameid` BIGINT NOT NULL,
	`supported_languages` VARCHAR(255) NOT NULL
);


CREATE TABLE IF NOT EXISTS `game_developers` (
	`gameid` BIGINT NOT NULL,
	`developers` VARCHAR(255) NOT NULL
);


ALTER TABLE `player_games`
ADD FOREIGN KEY(`playerid`) REFERENCES `players`(`playerid`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `history`
ADD FOREIGN KEY(`playerid`) REFERENCES `players`(`playerid`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `game_genres`
ADD FOREIGN KEY(`gameid`) REFERENCES `games`(`gameid`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `game_publishers`
ADD FOREIGN KEY(`gameid`) REFERENCES `games`(`gameid`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `game_developers`
ADD FOREIGN KEY(`gameid`) REFERENCES `games`(`gameid`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `game_languages`
ADD FOREIGN KEY(`gameid`) REFERENCES `games`(`gameid`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `history`
ADD FOREIGN KEY(`achievementid`) REFERENCES `achievements`(`achievementid`)
ON UPDATE NO ACTION ON DELETE NO ACTION;