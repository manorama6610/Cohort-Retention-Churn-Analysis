-- =============================================
-- Cohort Retention & Churn Analysis
-- Database: sql_course
-- Table: subscriptions
-- =============================================

-- Query 1: Total Users
SELECT COUNT(DISTINCT customer_id) AS total_users
FROM "subscriptions";

-- Query 2: Active Users
SELECT COUNT(DISTINCT customer_id) AS active_users
FROM "subscriptions"
WHERE canceled_date IS NULL;

-- Query 3: Churn Rate
SELECT 
    ROUND(
        COUNT(DISTINCT CASE WHEN canceled_date IS NOT NULL 
            THEN customer_id END) * 100.0 / 
        COUNT(DISTINCT customer_id), 2
    ) AS churn_rate
FROM "subscriptions";

-- Query 4: Paid Users %
SELECT
    ROUND(
        COUNT(DISTINCT CASE WHEN was_subscription_paid = 'Yes' 
            THEN customer_id END) * 100.0 / 
        COUNT(DISTINCT customer_id), 2
    ) AS paid_users_percentage
FROM "subscriptions";

-- Query 5: Revenue
SELECT 
    SUM(subscription_cost) AS total_revenue
FROM "subscriptions";

-- Query 6: Cohort Retention
WITH cohort_data AS (
    SELECT
        customer_id,
        DATE_TRUNC('month', created_date) AS cohort_month,
        created_date,
        canceled_date
    FROM "subscriptions"
),
cohort_size AS (
    SELECT
        cohort_month,
        COUNT(DISTINCT customer_id) AS cohort_users
    FROM cohort_data
    GROUP BY cohort_month
),
retention AS (
    SELECT
        cd.cohort_month,
        EXTRACT(YEAR FROM AGE(
            DATE_TRUNC('month', cd.created_date),
            cd.cohort_month
        )) * 12 +
        EXTRACT(MONTH FROM AGE(
            DATE_TRUNC('month', cd.created_date),
            cd.cohort_month
        )) AS months_active,
        COUNT(DISTINCT cd.customer_id) AS users_count
    FROM cohort_data cd
    WHERE cd.canceled_date IS NULL
       OR cd.canceled_date >= cd.created_date
    GROUP BY 1, 2
)
SELECT
    r.cohort_month,
    r.months_active,
    r.users_count,
    ROUND(
        r.users_count * 100.0 / cs.cohort_users,
        2
    ) AS retention_percentage
FROM retention r
JOIN cohort_size cs
    ON r.cohort_month = cs.cohort_month
ORDER BY
    r.cohort_month,
    r.months_active;