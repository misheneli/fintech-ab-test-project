-- Run 2_ltv_calculation.sql first in the same session.
-- Deposits are observed after enrollment. This is a descriptive comparison.
WITH deposit_segments AS (
    SELECT
        *,
        CASE WHEN first_deposit_date >= registration_date
               AND first_deposit_date < registration_date + INTERVAL '30 days'
             THEN 1 ELSE 0 END AS deposited_in_first_30_days
    FROM cohort_ltv_6m
    WHERE group_name = 'B'
)
SELECT
    deposited_in_first_30_days,
    COUNT(*) AS users,
    AVG(converted) AS conversion_rate,
    AVG(ltv) AS avg_ltv,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY ltv) AS median_ltv
FROM deposit_segments
GROUP BY deposited_in_first_30_days
ORDER BY deposited_in_first_30_days DESC;

WITH age_segments AS (
    SELECT
        *,
        CASE
            WHEN age BETWEEN 18 AND 25 THEN '18-25'
            WHEN age BETWEEN 26 AND 35 THEN '26-35'
            ELSE '36+'
        END AS age_group
    FROM cohort_ltv_6m
)
SELECT
    age_group,
    group_name,
    COUNT(*) AS users,
    AVG(converted) AS conversion_rate,
    AVG(ltv) AS avg_ltv
FROM age_segments
GROUP BY age_group, group_name
ORDER BY age_group, group_name;
