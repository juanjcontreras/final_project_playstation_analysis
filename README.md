PlayStation Analysis: What Makes a Game Bought AND Played?

Ironhack Data Analytics final project (Track B: MySQL + SQL + Python + dashboard).

Dashboard (Tableau Public): https://public.tableau.com/app/profile/juan.contreras3749/viz/gtavivisualization/Dashboard1

Business problem

What makes a PlayStation game both bought and played,
and what can Rockstar learn for GTA 6's post-launch period?

GTA 6 came out on 19 November 2026. Selling it is not the hard part. The real question is how to keep people playing for years, the way GTA V did.

Objectives

- Find what genres, platforms and games have the most owners.
- Check whether players actually play the games they buy (bought vs played).
- Check whether players keep playing after they buy (engagement and retention), with GTA V as the main case.
- Check whether price and markets (countries) affect ownership.
- Test two ideas with a paired t-test: does new content (GTA IV story DLC) bring players back, and do sales (GTA V discounts) bring new players?

Data

Kaggle dataset "Gaming Profiles 2025" (PlayStation folder only): [https://www.kaggle.com/datasets/artyomkruglov/gaming-profiles-2025-steam-playstation-xbox/data]
Files: games, players, purchased_games, achievements, history, prices.

The CSVs are too big for GitHub, so they are not in the repo.

Download them and put them in `data/raw/`.

Extra data: GTA V Steam price history (2015–2024) from the IsThereAnyDeal API.



Project structure

```
data/raw/       original CSVs (not in Git)
data/clean/     cleaned CSVs (not in Git)
notebooks/      one cleaning notebook per dataset + hypothesis test notebooks
sql_scripts/    MySQL scripts: database creation, data load, analysis queries (groups 1-6)
figures/        charts and the ERD (database diagram)
slides/         presentation
```

Installation instructions

1. Install uv
2. Run `uv sync` to install the libraries
3. Install MySQL 8 and MySQL Workbench
4. Put the 6 CSVs in `data/raw/`

Data cleaning

| dataset | main actions | clean files |
|---|---|---|
| history | dates to datetime, gameid taken from achievementid | history_clean.csv (19.5M rows) |
| games | titles stripped, list columns split into tables, names lowercased | games_clean + game_genres / publishers / developers / languages |
| purchased_games | libraries exploded to one row per player + game, 7 duplicates removed | player_games.csv (10.9M rows) |
| achievements | checks only, already clean | achievements_clean.csv |
| prices | kept the latest price per game | prices_clean.csv (30,721 rows) |
| players | checks only, already clean | players_clean.csv |

Analysis

"Played" means the player earned at least one trophy. Trophy history covers a sample of 5,000 players (2008–2024).

| group | question | main result |
|---|---|---|
| 1. Popularity | What do people own? | GTA V (PS4) is the #1 most-owned game (30,721 owners; 57,012 across PS3/PS4/PS5). |
| 2. Bought vs played | Do people play what they buy? | 87.1% of owned games are played. Free games and battle royale are played least. GTA V: 97%. |
| 3. Retention | Who is still playing after 90 days? | Average game 23.4%. GTA V 78.4% (#1); story only 61.6%, GTA Online adds the rest. |
| 4. Price & markets | Do price and country matter? | $60–69 games have ~14× more owners per game than $0–9 games. Latin America loves GTA V, Japan doesn't. |
| 5. GTA IV DLC | Did the 2010 story DLC bring players back? | Monthly active players went 58 → 198. 45% of DLC-window players were returners. |
| 6. GTA V sales | Do Steam sales bring new PlayStation players? | 702 new players during sales vs 560 before. |

Hypothesis tests (paired t-test, `scipy.stats.ttest_rel`, alpha = 0.05)

Test 1: GTA IV story DLC
- H0: trophies per player are the same in the 62 days before and after the DLC (13 April 2010).
- 577 players who owned GTA IV before the before-window: 0.74 → 2.10 trophies per player.
- t = 6.66, p ≈ 6e-11 → reject H0. Same result with 30, 90 and 180 day windows.
- 64% of after-window trophies were DLC trophies, so the DLC is the most likely cause.

Test 2: GTA V sales
- H0: new players are the same before and during a sale.
- All 98 sales: t = 2.11, p = 0.038 → reject H0.
- Without December (83 sales): t = 0.19, p = 0.85 → we found no evidence that sales bring new players.
- The effect comes from Christmas (December sales: 132 → 267), not from the discount.

Conclusions and recommendations for GTA 6

1. Plan the updates, not just the launch. GTA V's story faded after 3–4 months; GTA Online updates brought players back for years.
2. Release story expansions. GTA IV's DLC brought lapsed players back (proven with the t-test). GTA V never got one.
3. Don't rely on discounts. Sales didn't bring new players once Christmas was removed. Content beats price.
4. Full price is not a barrier for a must-have game, and Latin America is a strong market.

Limitations

- Only 5,000 players have trophy history and 46,582 have purchase data.
- Trophies are a stand-in for playing: a game played without earning a trophy counts as unplayed.
- About 20–26% of ids point to games missing from games.csv (kept).
- 54% of games have no language info.
- Prices cover only 22–25 Feb 2025 (no price history); usd is missing for ~22% of games. (reason steam dataset from IsThereAnyDeal was required)
- Some release dates are re-releases (e.g. GTA V shows 2022).
- The t-tests compare before vs after, with no control group, so they can't fully prove cause.
- Steam sale dates only partly match PlayStation sale dates; 2021–2024 come from the GTA V Premium Edition bundle.



How to reproduce the results:

1. To get the clean the data run the cleaning notebooks, they write the clean CSVs to data/clean/.
2. GTA V price history: get a free API key from IsThereAnyDeal (https://isthereanydeal.com/apps/my/) and save it in a .env file in the project folder as ITAD_API_KEY=your_key (the .env file is not in Git). Then run getting_gtav_history_prices.ipynb from notebooks. It writes gta_v_steam_price_changes.csv to data/clean/.
3. The database: in MySQL Workbench run database_creation.sql from sql_scripts, then load_script.sql from the same folder to load the clean CSVs. Then run gta_v_price_changes_creation.sql and gta_v_price_changes_population.sql to add the GTA V price table. The load scripts use my own folder path (C:/Users/juanj/...), so change it to your project folder before running them. If MySQL gives error 3948, run SET GLOBAL local_infile = 1; first.
4. Run the SQL queries from group1_queries.sql to group6_queries.sql. In group6_queries.sql, export the result of the query that lists every sale (the one ending in ORDER BY os.start_date) as gta_v_sales_new_players.csv in data/clean/. The Steam sales test reads it.
5. Run the hypothesis tests: hypothesis_gtaiv_dlcs.ipynb and hypothesis_gtav_steam_sales.ipynb from notebooks.
