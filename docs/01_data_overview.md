# 01 — Data Overview

## Source

> In May 2024, over 65,000 developers responded to Stack Overflow’s annual survey about coding, work, AI, and more.  
> The survey has seven sections, where sections 2–5 appear in a random order:
>
> 1. Basic Information  
> 2. Education, Work, and Career  
> 3. Technology and Tech Culture  
> 4. Stack Overflow Usage + Community  
> 5. Artificial Intelligence  
> 6. Professional Developer Series (Optional)  
> 7. Final Questions

Survey reference PDF (questionnaire): `raw_data/2024 Developer Survey.pdf`

- Original dataset (full export): Kaggle — **Stack Overflow Annual Developer Survey 2024** (berkayalan)  
  https://www.kaggle.com/datasets/berkayalan/stack-overflow-annual-developer-survey-2024

## Working file used in this repo
- File: `raw_data/survey_data_updated.csv` (working extract used during the IBM capstone flow)
- Note on size: The original export can be large (e.g., ~150MB).  
  This repo uses a smaller working extract (e.g., ~50MB) to keep Git operations fast and reviewer-friendly.

## Grain & identifier
- Grain: **1 row = 1 respondent**
- Primary key (expected): `ResponseId`

## Columns relevant to this project (trend-focused)
Multi-select columns are stored as `;`-separated strings.

- **Languages**
  - Current: `LanguageHaveWorkedWith`
  - Future:  `LanguageWantToWorkWith`
- **Databases**
  - Current: `DatabaseHaveWorkedWith`
  - Future:  `DatabaseWantToWorkWith`
- **Platforms**
  - Current: `PlatformHaveWorkedWith`
  - Future:  `PlatformWantToWorkWith`
- **Web frameworks**
  - Current: `WebframeHaveWorkedWith`
  - Future:  `WebframeWantToWorkWith`

Demographics used for context (examples):
- `Age`, `EdLevel`, `Country`

## Data products in this repo
To keep BI tools fast, this project produces compact datasets (exports/views) instead of using the full raw survey table.

1) **Cleaned wide table (post-ETL)**
- File: `artifacts/clean_data/survey_data_clean_wide.csv`
- Purpose: convert multi-select fields into flagged columns (binary indicators), then drop the original multi-select string columns for downstream use.

2) **Top 10 ranking table for Cognos dashboards**
- File: `artifacts/clean_data/cognos/tech_top10_for_cognos.csv`
- Columns: `group`, `stage`, `source_column`, `tech`, `respondent_count`, `rank`
- Purpose: a compact Top 10 ranking table used directly in Cognos charts.

3) **(Optional) Bridge table for Looker Studio (Top 10 only)**
- File: `artifacts/clean_data/lookers/survey_data_bridge_top10_now_then.csv`
- Columns: `ResponseId`, `category`, `status`, `item`
- Purpose: a BI-friendly long table filtered to Top 10 items.
  - `category` is used to filter the dashboard by category: `language`, `database`, `platform`, `webframe`
  - `status` is used as a toggle between “have” (have worked with) and “want” (want to work with)
