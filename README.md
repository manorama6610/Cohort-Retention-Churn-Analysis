# 📊 Cohort Retention & Churn Analysis

> An end-to-end data analytics project uncovering subscription behavior, 
> user retention patterns, and churn drivers using PostgreSQL and Power BI.

![Dashboard](https://github.com/manorama6610/Cohort-Retention-Churn-Analysis/blob/main/Dashboard-Screenshot.png)

---

## 🎯 Project Objective
To analyze subscription data of 3,000+ users across 13 monthly cohorts 
and identify key retention and churn patterns to support 
data-driven business decisions.

---

## 🛠️ Tools & Technologies
| Tool | Purpose |
|------|---------|
| PostgreSQL | Data extraction and querying |
| Power BI Desktop | Dashboard and visualization |
| DAX | Calculated measures and KPIs |
| Power Query | Data transformation and modeling |

---

## 📁 Repository Structure
```
├── cohort_analysis_queries.sql   # PostgreSQL queries
├── data-1773903999350.csv        # Cohort retention data
├── subscriptions.csv             # Raw subscription data
├── Cohort_Retention_Churn_Analysis.pbix  # Power BI dashboard
├── dashboard_screenshot.png      # Dashboard preview
└── README.md                     # Project documentation
```
---

## 📊 Dashboard Features
| Visual | Description |
|--------|-------------|
| KPI Cards | Total Users, Active Users, Churn Rate, Paid Users %, Revenue |
| Cohort Heatmap Matrix | Color-coded retention % across 13 cohorts and 6 months |
| Paid vs Unpaid Retention | Comparative line chart showing retention curves |
| User Lifetime Distribution | Bar chart showing how long users stay subscribed |
| Churn by Month | Monthly churn trends from Sep 2022 to Sep 2023 |
| Key Insights Panel | Summary of actionable business findings |

---

## 🔍 Key Findings
- 📉 **65% of users churn** within the first 3 months — onboarding issue
- 💰 **Paid users retain 3x longer** than unpaid users
- 📅 **Feb & Jan 2023** cohorts show the highest churn rates
- 📈 **Retention stabilizes** after month 6 for loyal users
- 👥 **96% of users** are paid subscribers
- 💵 **Total Revenue** of $120K across the analysis period

---

## 🗄️ SQL Queries
The following analyses were performed in PostgreSQL:
- Total Users Count
- Active Users Count
- Churn Rate Calculation
- Paid Users Percentage
- Revenue Calculation
- Cohort Retention Analysis (main query)

---

## 📈 Data Pipeline
```
PostgreSQL Database
       ↓
  SQL Queries
       ↓
  CSV Export
       ↓
Power Query (Transform)
       ↓
  DAX Measures
       ↓
Power BI Dashboard
```

---

## 💡 Business Recommendations
1. **Improve onboarding** — 65% churn in first 3 months indicates 
   onboarding experience needs improvement
2. **Target unpaid users** — Convert unpaid to paid as paid users 
   retain significantly longer
3. **Focus on Jan-Feb 2023** cohorts — Investigate what caused 
   higher churn in these months
4. **Reward loyal users** — Users who pass month 6 are highly 
   loyal and worth retention programs

---

## 👤 Author
**Manorama**  
Data Analyst | PostgreSQL | Power BI | DAX

[![GitHub](https://img.shields.io/badge/GitHub-manorama6610-black?logo=github)](https://github.com/manorama6610)

---

## ⭐ If you found this project useful, please give it a star!
