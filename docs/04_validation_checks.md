# 04 — Validation Checks

These checks ensure correctness after splitting multi-select fields and reducing to Top 10 datasets.

## A) Base dataset sanity
1) **Primary key presence**
   - `ResponseId` exists and is not NULL.

2) **Distinct respondents baseline**
   - Record `COUNT(DISTINCT ResponseId)` from the working dataset.

## B) Split/explode sanity (bridge table)
3) **No delimiter leakage**
   - In the bridge table, `item` must not contain `;`.

4) **No empty items**
   - `item` is not blank after trim.

5) **Respondent coverage preserved**
   - `COUNT(DISTINCT ResponseId)` from the bridge (for each category/status) should be <= base,
     and should match expectations given missing answers.

6) **Spot checks**
   - Pick 10–20 respondents and manually confirm their selected items appear as individual rows.

## C) Aggregation sanity (Top 10)
7) **Distinct-count rule**
   - `respondent_count` uses `COUNT(DISTINCT ResponseId)` (not raw bridge row count).

8) **Rank rule**
   - Ranking is computed within each `category` + `status`.

9) **Cross-artifact consistency**
   - Top 10 lists and counts match across:
     - Cognos dashboard
     - PDF export
     - Looker Studio backup (if used)

## D) Reduced dataset correctness
10) **Bridge filtered to Top 10**
    - `survey_data_bridge_top10_now_then` contains only items present in `tech_top10_for_cognos`
      for the corresponding category/status.

---
Owner: Watcharapong “Dui” Moonrin
