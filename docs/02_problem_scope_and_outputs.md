# 02 — Problem, Scope, and Outputs

## Problem statement
This project summarizes technology trends from the **Stack Overflow Developer Survey 2024**:

- **Current (Have worked with):** what respondents used in 2024  
- **Future (Want to work with):** next-year interest signal  
- A **light demographics snapshot** for context (age, education, geography)

Focus categories:
- Languages
- Databases
- Platforms
- Web frameworks
- Demographics

## Scope (in-scope)
- Top 10 trend ranking using **distinct respondent counts**
- A small set of demographics charts (overview-level)
- A **document-first** repo: short README + supporting docs
- Produce **BI-friendly datasets** (compact tables/files) instead of committing full raw exports

## Out of scope
- Deep segmentation (e.g., by role/country/industry), unless explicitly added later
- Predictive modeling / forecasting
- Advanced statistical analysis

## Key challenge (multi-select columns)
Many trend fields are **multi-select**, stored as a single `;`-separated string, e.g.:

`HTML/CSS;JavaScript;TypeScript`

If aggregated as-is, charts may rank **combinations** instead of individual technologies, which distorts “Top 10” results.

## Approach used here
- Split multi-select values and normalize them into downstream-friendly structures
- Drop raw multi-select string columns for BI use
- Use SQL to create **small Top 10 datasets** for dashboards

Primary data products:
- `artifacts/clean_data/survey_data_clean_wide.csv`  
  Wide, flagged dataset created after ETL (used as the base for SQL aggregations)
- `artifacts/clean_data/cognos/tech_top10_for_cognos.csv`  
  Top 10 ranking table for Cognos charts
- `artifacts/clean_data/lookers/survey_data_bridge_top10_now_then.csv` (optional)  
  Long (bridge) table filtered to Top 10 items for Looker Studio backup

> SQL scripts referenced in this repo live under `artifacts/sql/` (Postgres).

## Outputs
Dashboards:
- [IBM Cognos (primary)](https://ap2.ca.analytics.ibm.com/bi/?perspective=dashboard&pathRef=.my_folders%2FCapstone%2BDashboard%2BFinal&action=view&mode=dashboard&subView=model0000019bcfc8d7e7_00000003&nav_filter=true)
  PDF export: `artifacts/dashboards/CapstoneDashboardFinal.pdf`
- [Looker Studio (backup)](https://lookerstudio.google.com/reporting/52b6fd33-3522-4a29-b43b-30cb14a99992)
