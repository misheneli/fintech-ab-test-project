-- Run in the same PostgreSQL session as 3_additional_analysis.sql.
-- LTV is the sum of paid subscription events and commissions from the
-- half-open window [registration date, registration date + 6 months).
CREATE OR REPLACE TEMP VIEW cohort_ltv_6m AS
WITH cohort AS (
    SELECT user_id, group_name, age, first_deposit_date, registration_date
    FROM users
    WHERE registration_date >= DATE '2023-11-01'
      AND registration_date < DATE '2023-11-22'
),
subscription_revenue AS (
    SELECT c.user_id, COUNT(*) AS paid_events
    FROM cohort c
    JOIN subscriptions s ON s.user_id = c.user_id
    WHERE s.payment_status = 'success'
      AND s.payment_date >= c.registration_date
      AND s.payment_date < c.registration_date + INTERVAL '6 months'
    GROUP BY c.user_id
),
trade_revenue AS (
    SELECT c.user_id, SUM(t.commission_usd) AS total_commission
    FROM cohort c
    JOIN trades t ON t.user_id = c.user_id
    WHERE t.trade_date >= c.registration_date
      AND t.trade_date < c.registration_date + INTERVAL '6 months'
    GROUP BY c.user_id
)
SELECT
    c.*,
    10 * COALESCE(s.paid_events, 0) + COALESCE(t.total_commission, 0) AS ltv,
    CASE WHEN s.paid_events > 0 THEN 1 ELSE 0 END AS converted
FROM cohort c
LEFT JOIN subscription_revenue s ON s.user_id = c.user_id
LEFT JOIN trade_revenue t ON t.user_id = c.user_id;

SELECT
    group_name,
    COUNT(*) AS total_users,
    AVG(converted) AS conversion_rate,
    AVG(ltv) AS avg_ltv,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY ltv) AS median_ltv
FROM cohort_ltv_6m
GROUP BY group_name
ORDER BY group_name;
