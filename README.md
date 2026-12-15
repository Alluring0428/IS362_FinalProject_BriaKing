# IS 362 Final Project: Critic Reviews vs. Audience Ratings Across Movie Genres

**Author:** Bria King  
**Course:** IS 362 — Data Acquisition and Management  

## Project Overview
This project compares how professional film critics rate movies versus how everyday audiences rate them across different genres. Using **399 matched movies**, the notebook cleans and normalizes both datasets onto a 0–100 scale, stores them in a Third Normal Form (3NF) SQLite database, and uses statistical testing and linear regression to measure where critics and viewers agree or diverge.

## Data Sources
* **GroupLens MovieLens (`ml-latest-small`):** Everyday viewer star ratings (`0.5–5.0` scale) and movie metadata loaded directly from the web.
* **OMDb REST API:** Professional critic scores (**Metascore** and **Rotten Tomatoes** percentages) matched via IMDb IDs, backed by a cached JSON snapshot in this repository so every cell runs smoothly without needing a live API key.

## Repository Contents
* `IS362_FinalProject_BriaKing.ipynb` — Complete, self-contained Jupyter Notebook covering data acquisition, cleaning, 3NF SQL normalization, statistical analysis, visualizations, and linear regression rankings.
* `data/omdb_reviews_cache.json` — Cached OMDb API response file so the notebook runs end-to-end without requiring a personal API key.
* `sql/schema.sql` — Third Normal Form (3NF) relational schema (`CREATE TABLE` statements) for the five normalized SQL tables.

## Key Takeaways
* Critics rated **14 out of 16 major genres** higher on average than everyday audiences, with the largest gaps in **Animation (+14.1 points)**, **Children (+11.2)**, and **Musical (+9.8)**.
* **War (-2.2)** and **Action (-1.8)** were the only genres where everyday viewers rated movies higher on average than critics.
* A paired t-test ($p = 2.31 \times 10^{-5}$) and one-way ANOVA across genres ($p = 6.72 \times 10^{-16}$) confirm that these rating gaps are statistically significant.

## How to Run
1. Open `IS362_FinalProject_BriaKing.ipynb` in Jupyter Notebook or JupyterLab.
2. Select **Kernel → Restart & Run All**. All datasets load automatically from public URLs with no local file paths required.
