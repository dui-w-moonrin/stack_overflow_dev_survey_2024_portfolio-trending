# 03 — Transformation Rules (ETL/ELT)

This repo is **document-first**. It includes **minimal SQL scripts** for reproducibility, while the main focus is on clear artifacts and documentation.

## 1) Split multi-select fields
Many survey columns are multi-select and stored as `;`-separated strings.

- **Delimiter:** `;`
- Split each value into items
- Trim whitespace around each item
- Drop empty items

Example:
- Input: `JavaScript;SQL;HTML/CSS`
- Output items: `JavaScript`, `SQL`, `HTML/CSS`

## 2) Build a cleaned wide table (flags) — base dataset
After splitting, multi-select items are converted into **flag columns** (0/1) at respondent level.
The original raw multi-select string columns are **not used downstream** for BI datasets.

- Output artifact: `artifacts/clean_data/survey_data_clean_wide.csv`
- Grain: **1 row = 1 respondent**
- Example flag columns:
  - `languagehaveworkedwith__sql = 1`
  - `languagewanttoworkwith__python = 1`

This wide table is the **base dataset** for all SQL aggregations.

## 3) Reduce data for BI (Top 10 tables) — SQL (Postgres)
To keep dashboards fast, the wide table is reduced into compact Top 10 datasets using SQL:

- `tech_top10_for_cognos`  
  Ranking table used directly by Cognos charts
- `survey_data_bridge_top10_now_then` (optional)  
  Long (bridge) table filtered to Top 10 items for Looker Studio backup

Counting rule (trend metric):
- Trend ranking is based on **distinct respondent counts**.
- When computed from wide flags, this is equivalent to **SUM(flag)** per technology.

Ranking rule:
- `rank = dense_rank() over (partition by group, stage order by respondent_count desc, tech asc)`

SQL location:
- `artifacts/sql/tech_top10_for_cognos.sql`
- `artifacts/sql/survey_data_bridge_top10_now_then.sql`

## 4) Optional bridge table (Looker Studio backup)
For Looker Studio, a **long (bridge) table** filtered to Top 10 items can be used as a single datasource.

Recommended schema:
- `ResponseId`
- `category` ∈ {`language`, `database`, `platform`, `webframework`}
- `status` ∈ {`now`, `then`} *(or `have`, `want` — keep consistent with the dashboard)*
- `item` = technology label

This design enables:
- filtering by `cat` (category selector)
- toggling by `status` (now vs then)
