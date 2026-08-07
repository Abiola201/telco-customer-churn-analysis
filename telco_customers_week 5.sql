-- WEEK 5 CASE STUDY: Telco Customer Churn — EXPLORATION QUERIES ONLY
-- Safe to run this whole file top-to-bottom (no DROP/CREATE TABLE in here)
-- Run against the telco_customers database, already-loaded table

-- ============================================================

-- 3.1 Row count and quick sanity check
SELECT COUNT(*) AS total_customers FROM telco_customers;

-- 3.2 Overall churn rate
SELECT
    churn,
    COUNT(*) AS customers,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct_of_total
FROM telco_customers
GROUP BY churn;

-- 3.3 Churn rate by contract type (expect month-to-month to dominate)
SELECT
    contract,
    COUNT(*) AS customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS churn_rate_pct
FROM telco_customers
GROUP BY contract
ORDER BY churn_rate_pct DESC;

-- 3.4 Churn rate by internet service type
SELECT
    internet_service,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS churn_rate_pct
FROM telco_customers
GROUP BY internet_service
ORDER BY churn_rate_pct DESC;

-- 3.5 Churn rate by payment method
SELECT
    payment_method,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS churn_rate_pct
FROM telco_customers
GROUP BY payment_method
ORDER BY churn_rate_pct DESC;

-- 3.6 Tenure comparison: churned vs retained customers
SELECT
    churn,
    ROUND(AVG(tenure), 1) AS avg_tenure_months,
    MIN(tenure) AS min_tenure,
    MAX(tenure) AS max_tenure
FROM telco_customers
GROUP BY churn;

-- 3.7 Monthly charges comparison: churned vs retained
SELECT
    churn,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges,
    ROUND(MIN(monthly_charges), 2) AS min_monthly_charges,
    ROUND(MAX(monthly_charges), 2) AS max_monthly_charges
FROM telco_customers
GROUP BY churn;

-- 3.8 Tenure buckets vs churn (new vs established customers)
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49+ months'
    END AS tenure_bucket,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS churn_rate_pct
FROM telco_customers
GROUP BY tenure_bucket
ORDER BY MIN(tenure);

-- 3.9 Effect of add-on services (tech support, online security) on churn
SELECT
    tech_support,
    online_security,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS churn_rate_pct
FROM telco_customers
WHERE internet_service <> 'No'
GROUP BY tech_support, online_security
ORDER BY churn_rate_pct DESC;

-- 3.10 Senior citizens vs churn
SELECT
    CASE WHEN senior_citizen = 1 THEN 'Senior' ELSE 'Non-senior' END AS age_group,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS churn_rate_pct
FROM telco_customers
GROUP BY senior_citizen;

-- 3.11 Paperless billing vs churn
SELECT
    paperless_billing,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS churn_rate_pct
FROM telco_customers
GROUP BY paperless_billing;

-- 3.12 High-value at-risk segment: month-to-month + high monthly charges + low tenure
SELECT
    COUNT(*) AS at_risk_customers,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges,
    ROUND(SUM(monthly_charges), 2) AS monthly_revenue_at_risk
FROM telco_customers
WHERE contract = 'Month-to-month'
  AND monthly_charges > (SELECT AVG(monthly_charges) FROM telco_customers)
  AND tenure <= 12
  AND churn = 'No';  -- still active, but fits the churn profile