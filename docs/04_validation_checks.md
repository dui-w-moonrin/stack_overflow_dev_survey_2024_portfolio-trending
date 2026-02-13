# 04 — Validation Checks

These checks ensure correctness after transforming multi-select fields and reducing the dataset to **Top 10** outputs for BI dashboards.

## A) Base dataset sanity
1) **Primary key presence**
   - `ResponseId` exists and is not NULL.

2) **Distinct respondents baseline**
   - Record `COUNT(DISTINCT ResponseId)` from the working dataset (raw/working extract).

## B) Cleaned wide table sanity (flags)
3) **Wide-table grain**
   - `survey_data_clean_wide` must be **1 row per respondent**.
   - `COUNT(*)` should equal `COUNT(DISTINCT ResponseId)` in the wide table.

4) **No delimiter leakage downstream**
   - Downstream BI datasets should not rely on raw multi-select strings containing `;`.
   - Flag columns should be 0/1 only.

5) **Flag value validity**
   - Flag columns contain only `{0, 1}` (or TRUE/FALSE, if applicable).
   - Document any columns that legitimately allow NULL.

6) **Respondent coverage preserved**
   - `COUNT(DISTINCT ResponseId)` in the wide table matches the baseline (or document any expected loss due to cleaning).

## C) Aggregation sanity (Top 10 ranking table)
7) **Counting rule**
   - Ranking is based on **distinct respondent counts**.
   - If computed from wide flags, `respondent_count` should equal **SUM(flag)** per technology.

8) **Rank rule**
   - Ranking is computed within each `group` + `stage` (or equivalent).
   - A stable tie-breaker is used (e.g., `tech asc`).

9) **Top 10 limit**
   - Each `group` + `stage` must contain **<= 10** ranked rows.

## D) Optional bridge sanity (Looker backup)
10) **Domain check**
   - `category` values are only: `language`, `database`, `platform`, `webframework`
   - `status` values match the dashboard convention (e.g., `now/then` or `have/want`) and are consistent across the dataset.

11) **Bridge filtered to Top 10**
   - `survey_data_bridge_top10_now_then` contains only items present in `tech_top10_for_cognos`
     for the corresponding category/status mapping.

12) **Spot checks**
   - Pick 10–20 respondents and manually confirm:
     - their flags in the wide table match expected selections
     - (if bridge is used) their items appear correctly in the bridge table

## E) Cross-artifact consistency (final output)
13) **Dashboard consistency**
   - Top 10 lists and counts match across:
     - Cognos dashboard
     - PDF export
     - Looker Studio backup (if used)
