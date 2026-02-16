# Delivery Logistics Data Analysis

**Portfolio project for Data Analyst roles**. End-to-end analysis: data cleaning, EDA, SQL, KPI dashboard, and business recommendations.

---

## Problem statement

Analyze logistics delivery data to:

- **Identify delay patterns** (city, zone, distance, partner)
- **Measure delivery partner efficiency** (on-time %, success rate)
- **Compare city/zone-wise performance** (SLA miss)
- **Suggest operational improvements** (reassign partners, micro-hubs, incentives)

---

## Step-by-step implementation

| Step | Description |
|------|-------------|
| **1. Data cleaning & preparation** | Parse time columns, derive `delay_minutes` / `is_delayed`, add `city` and `zone`. Output: `data/processed/delivery_data_cleaned.csv`. |
| **2. Exploratory Data Analysis (EDA)** | **Key questions:** Which cities have highest delay %? Which zones miss SLAs? Does distance affect delay? Best vs worst delivery partners? **Visualizations:** Bar charts (city vs delay rate), boxplots (distance vs delivery time), heatmaps (zone-wise delays). |
| **3. SQL analysis** | Business SQL queries: city-wise average delay, top 5 worst/best partners, zone-wise delay %, distance vs delay. Runnable in `04_sql_analysis.ipynb` (SQLite). |
| **4. KPI dashboard** | Delivery Success Rate, Average Delivery Time, Delay % by City, Top Performing Partners (Python; same KPIs for Power BI/Tableau). ||

---

## What’s in the repo

| Asset | Description |
|-------|-------------|
| **Data** | `data/raw/delivery_data.csv` (25k rows). `data/processed/delivery_data_cleaned.csv` (created by notebook 02). |
| **Notebooks** | 01 Understanding → 02 Cleaning → 03 EDA → 04 SQL → 05 KPI Dashboard. Optional: `03_analysis_and_insights.ipynb` (partner/region deep-dive). |
| **SQL** | `sql/schema.sql`, `sql/queries.sql` — interview-style business queries. |
| **Docs** | `README.md`, `docs/INSIGHTS_AND_RECOMMENDATIONS.md` |

---

## Tech stack

- **Python 3** — pandas, numpy, matplotlib, seaborn
- **SQL** — SQLite (in-memory from CSV) for business queries
- **Jupyter** — run all notebooks from project root or `notebooks/`

---

## How to run (no errors)

1. **Install dependencies:**
   ```bash
   pip install -r requirements.txt
   ```
2. **Run notebooks in order** (from project root, so paths like `../data/processed/` resolve):
   - `notebooks/01_data_understanding.ipynb` — explore raw data
   - `notebooks/02_data_cleaning.ipynb` — clean data, create `city`, `zone`, `delay_minutes`; saves to `data/processed/delivery_data_cleaned.csv`
   - `notebooks/03_eda.ipynb` — EDA: city/zone delay %, distance vs delay, best/worst partners, bar/box/heatmap
   - `notebooks/04_sql_analysis.ipynb` — load CSV into SQLite, run business SQL queries
   - `notebooks/05_kpi_dashboard.ipynb` — KPI dashboard (success rate, avg time, delay % by city, top partners)
3. **Optional:** `notebooks/03_analysis_and_insights.ipynb` — extra partner/region/weather analysis.

---

## GitHub folder structure

```
delivery-logistics-data-analysis/
├── README.md
├── requirements.txt
├── RESUME_BULLETS.md
├── data/
│   ├── raw/
│   │   └── delivery_data.csv
│   └── processed/
│       └── delivery_data_cleaned.csv   # from 02_data_cleaning
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   ├── 02_data_cleaning.ipynb
│   ├── 03_eda.ipynb
│   ├── 03_analysis_and_insights.ipynb  # optional
│   ├── 04_sql_analysis.ipynb
│   └── 05_kpi_dashboard.ipynb
├── sql/
│   ├── schema.sql
│   └── queries.sql
└── docs/
    ├── INSIGHTS_AND_RECOMMENDATIONS.md
    └── CASE_STUDY_SHADOWFAX.md
```