# 03 — Transformation Rules (ETL/ELT)

This repo is document-first (no code committed).  
The rules below describe how multi-select survey data is transformed into BI-friendly datasets.

## 1) Split multi-select fields
- Multi-select columns contain multiple items separated by `;`
- **Delimiter:** `;`
- Split each value into an array of items
- Trim whitespace around each item
- Drop empty items

Example:
- Input: `JavaScript;SQL;HTML/CSS`
- Output rows (long): `JavaScript`, `SQL`, `HTML/CSS`

## 2) Create a bridge (long) table
Produce a respondent–item bridge table with a standard schema:

- `ResponseId` (respondent id)
- `category`  ∈ {`language`, `database`, `platform`, `webframe`}
- `status`    ∈ {`have`, `want`}
- `item`      = single technology label

This enables correct counting and flexible filtering in BI tools.

## 3) Drop the original raw multi-select columns (downstream)
After the bridge is produced:
- Do **not** use the original multi-select string columns in BI datasets
- Keep either:
  - the bridge table (long), or
  - wide flags (optional) derived from the bridge

## 4) Reduce data for BI (Top 10)
To keep dashboards fast:
- Compute Top 10 items per `category` + `status` using:
  - `respondent_count = COUNT(DISTINCT ResponseId)`
  - `rank = dense_rank() over (...)`
- Create:
  - `tech_top10_for_cognos` (ranking table)
  - `survey_data_bridge_top10_now_then` (bridge filtered to Top 10)

## 5) Wide flags (optional)
When a wide schema is preferred:
- Pivot Top 10 items into boolean/int flags per respondent (e.g., `lang_have_sql = 1`)
- Use only Top 10 items to keep the wide table manageable

---
Owner: Watcharapong “Dui” Moonrin
