PlayStation Analysis: What Makes a Game Bought AND Played?

Ironhack Data Analytics final project.

Business question: what makes a PlayStation game both bought and played,
and what can Rockstar learn for GTA 6's post-launch period?

Objectives:

- Check whether players keep playing after they buy (engagement and retention).
- Check whether price and the number of languages affect ownership.
- Find what genres and publisher have the most owners.

Data
Kaggle dataset "Gaming Profiles 2025" (PlayStation folder only): [https://www.kaggle.com/datasets/artyomkruglov/gaming-profiles-2025-steam-playstation-xbox/data]
Files: games, players, purchased_games, achievements, history, prices.

The CSVs are too big for GitHub (history.csv is ~800 MB), so they are not in the repo.

Download them and put them in `data/raw/`.

Setup

1. Install [uv](https://docs.astral.sh/uv/)
2. Run `uv sync` to install the libraries
3. Put the 6 CSVs in `data/raw/`
4. Run the notebooks in `notebooks/` (kernel: "Python (final_project_playstation_analysis)")

Project structure

data/raw/       original CSVs (not in Git)
data/clean/     cleaned CSVs (not in Git)
notebooks/      one cleaning notebook per dataset
sql_scripts/    MySQL scripts (coming next)
figures/        charts
slides/         presentation

 Data cleaning

| dataset | main actions | clean files |
|---|---|---|
| history | dates to datetime, gameid taken from achievementid | history_clean.csv (19.5M rows) |
| games | titles stripped, list columns split into tables, names lowercased | games_clean + game_genres / publishers / developers / languages |
| purchased_games | libraries exploded to one row per player + game, 7 duplicates removed | player_games.csv (10.9M rows) |
| achievements | checks only, already clean | achievements_clean.csv |
| prices | kept the latest price per game | prices_clean.csv (30,721 rows) |
| players | checks only, already clean | players_clean.csv |

 Limitations
- Only 5,000 players have trophy history and 46,582 have purchase data.
- About 20–26% of ids point to games missing from games.csv (kept).
- 54% of games have no language info.
- Prices cover only 22–25 Feb 2025 (no price history); usd is missing for ~22% of games.
- Some release dates are re-releases (e.g. GTA V shows 2022).

