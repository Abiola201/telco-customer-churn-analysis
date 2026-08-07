# Telco Customer Churn Analysis

Business Analytics Case Study — Week 5, AnalystLab Africa

## Overview

An end-to-end analysis of customer churn for a telecom provider, using SQL for exploratory analysis and Power BI for an interactive dashboard. The goal: identify which customer segments and service factors are most strongly linked to churn, and translate those findings into actionable business recommendations.

**Dataset:** [Telco Customer Churn](https://www.kaggle.com/datasets/blastchar/telco-customer-churn) (Kaggle) — 7,043 customers, 21 features

**Tools:** PostgreSQL (SQL) · Power BI (DAX, data visualization)

## Key Findings

| Driver | Segment | Churn Rate |
|---|---|---|
| Contract Type | Month-to-month | 42.7% |
| | One year | 11.3% |
| | Two year | 2.8% |
| Internet Service | Fiber optic | ~42% |
| | DSL | ~19% |
| | No internet | ~7% |
| Tech Support | No tech support | ~42% |
| | Has tech support | ~15% |
| Senior Citizen | Senior | 42% |
| | Non-senior | 24% |
| Payment Method | Electronic check | ~45-47% |

**Overall:** 26.5% churn rate · $139K monthly revenue at risk

Contract type is the single strongest churn driver — month-to-month customers churn at **15x** the rate of two-year contract customers.

## Repository Contents

- `/sql` — SQL scripts for table setup and exploratory churn-rate queries (PostgreSQL)
- `/dashboard` — Power BI dashboard screenshot
- `/report` — 5-page business analytics report (Word)
- `/presentation` — Slide deck summarizing the findings and recommendations (PowerPoint)

## Recommendations

1. Incentivize month-to-month customers to move to longer contracts
2. Bundle tech support with fiber optic plans
3. Review and simplify the electronic check payment experience
4. Build a senior-focused retention program
5. Prioritize customers who fall into multiple risk categories at once

---
Part of the AnalystLab Africa Data Analytics Program.
