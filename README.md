# Stack Overflow Developer Survey 2024 — Trending Snapshot
**WATCHARAPONG “DUI” MOONRIN**

## About This Project
This repository is a **document-first** portfolio artifact derived from my IBM capstone presentation for the [IBM Data Analyst Professional Certificate](https://www.coursera.org/account/accomplishments/specialization/LKMDFVU9N4CF) (11 courses). 
`artifacts/spl_IBM_da_01_IBM_Data_Analyst.pdf`

It showcases:
- A trends-focused dashboard (current vs. next-year interest)
- Key insights summarized for fast review
- A clear, reproducible explanation of the ETL/ELT thinking behind the results

> Note: This repo does **not** include the full capstone submission package to avoid enabling copy/reuse by other learners.

## Data Source
![Dataset cover](/images/dataset_cover.png "Dataset Cover")

- Kaggle dataset: **Stack Overflow Annual Developer Survey 2024** (berkayalan)  
  https://www.kaggle.com/datasets/berkayalan/stack-overflow-annual-developer-survey-2024

## What’s Inside (Trends: 2024 vs Next Year)
This project summarizes **current (2024)** and **future (next-year)** technology trends, focusing on:
- Programming languages
- Databases
- Platforms
- Web frameworks
- Demographics (age, education, geography)

## Dashboards & Exports
- [**IBM Cognos Dashboard (primary):**](https://ap2.ca.analytics.ibm.com/bi/?perspective=dashboard&pathRef=.my_folders%2FCapstone%2BDashboard%2BFinal&action=view&mode=dashboard&subView=model0000019bcfc8d7e7_00000003&nav_filter=true)  
  *(IBM account required)*

- **PDF export (offline copy):**  
  `/artifacts/dashboards/CapstoneDashboardFinal.pdf`

- [**Looker Studio version (backup):**](https://lookerstudio.google.com/reporting/52b6fd33-3522-4a29-b43b-30cb14a99992)
  *(Google account required)*

> Visualization styles differ between Cognos and Looker Studio due to platform limitations,  
> but the **underlying counts and rankings are aligned**.

---

## Key Findings

### 1) Languages
![Language trends](/images/languages_trends.png "Language Trends")

**Findings**
- **JavaScript** and **SQL** are #1–#2 in both current usage and next-year demand.
- **TypeScript** and **Python** remain strong, indicating sustained demand across web + data workflows.
- **Go** and **Rust** appear in the “Want” Top 10, suggesting rising interest in performance-oriented languages.

**Implications**
- Keep **JavaScript + SQL** as core hiring/upskilling priorities (high coverage across roles).
- Strengthen **TypeScript + Python** tracks to support full-stack and analytics automation.
- Add targeted learning paths for **Go/Rust** for teams building performance or cloud-native services.

### 2) Databases
![Database trends](/images/database_trends.png "Database Trends")

**Findings**
- **PostgreSQL** is the clear #1 database for both current use and next-year interest.
- **MySQL** and **SQL Server** remain core production databases with stable demand.
- **Redis** becomes more prominent in next-year “Want,” signaling growing need for caching and real-time patterns.

**Implications**
- Make **PostgreSQL** a default skill baseline for hiring and internal upskilling.
- Maintain support for **MySQL/SQL Server** to match enterprise ecosystems and legacy systems.
- Add **Redis** (and NoSQL basics via **MongoDB**) as targeted tracks for scalable applications.

### 3) Platforms & Web Frameworks
![Current services](/images/current_services.png "Current Services")

Current usage shows **AWS** leading cloud platforms, while **React** and **Node.js** dominate web frameworks among respondents.

![Future services](/images/future_services.png "Future Services")

Next-year interest remains concentrated on **AWS** and major cloud ecosystems, with **React/Node.js** continuing as top targets for web development.

### 4) Demographics
![Demographics](/images/demographics.png "Demographics")

Respondents skew **early-career** (18–24 as the largest group), represent a wide set of countries, and mostly report **Bachelor’s/Master’s** education.  
This context helps interpret trend signals (audience composition matters).

---

## Repo Structure
- `raw_data/` — original dataset files (as-is)
- `artifacts/` — exported dashboard PDFs, cleaned extracts, certification evidence
- `docs/` — ETL/ELT notes, transformation rules, validation notes
- `images/` — images used in this README

## Notes
This repo is intentionally **document-first** (no code).  
The goal is to provide clear, reviewer-friendly artifacts and reproducible documentation.
