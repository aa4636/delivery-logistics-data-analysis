# Case Study: Delivery Logistics Data Analysis
---

## Objective

Analyze logistics delivery data to:

1. **Identify delay patterns** (city, zone, distance, partner)
2. **Measure delivery partner efficiency** (on-time %, success rate, ratings)
3. **Compare city/zone-wise performance** (SLA miss, delay %)
4. **Suggest operational improvements** (reassign partners, micro-hubs, incentives)

---

## Approach

| Step | Description |
|------|-------------|
| **1. Data cleaning & preparation** | Raw delivery data cleaned: time columns parsed, delay minutes and on-time flag derived, city/zone added for geography-level analysis. |
| **2. Exploratory Data Analysis (EDA)** | Answered: Which cities have highest delay %? Which zones miss SLAs? Does distance affect delay? Best vs worst delivery partners? Used bar charts, boxplots, heatmaps. |
| **3. SQL analysis** | Business queries in SQL (city-wise average delay, top 5 worst/best partners, zone-wise delay %, distance buckets). Demonstrates real SQL querying for interviews. |
| **4. KPI dashboard** | Delivery Success Rate, Average Delivery Time, Delay % by City, Top Performing Partners |
| **5. Insights & recommendations** | Documented insights (zones, distance, partner spread) and recommendations (reassign partners, micro-hubs, incentivize top partners). |

---

## Key deliverables

- **Cleaned dataset** with `delay_minutes`, `is_delayed`, `city`, `zone`, `delivery_time_min`, `expected_time_min` for analysis and SQL.
- **EDA notebook** with visualizations: city delay %, zone SLA, distance vs delivery time/delay, partner comparison, zone × mode heatmap.
- **SQL queries** (in `sql/queries.sql`) and runnable **SQL analysis notebook** (SQLite + pandas).
- **KPI dashboard** (Python) with the same metrics that would go on a Power BI/Tableau dashboard.
- **Insights & recommendations** document for stakeholder-style discussion.

## How to run the project

1. Run **01_data_understanding.ipynb** → explore raw data.  
2. Run **02_data_cleaning.ipynb** → produce `data/processed/delivery_data_cleaned.csv`.  
3. Run **03_eda.ipynb** → EDA and visualizations.  
4. Run **04_sql_analysis.ipynb** → SQL business queries.  
5. Run **05_kpi_dashboard.ipynb** → KPI dashboard.  
6. Read **docs/INSIGHTS_AND_RECOMMENDATIONS.md** for insights and recommendations.

All steps use the same cleaned dataset and run without external APIs.
