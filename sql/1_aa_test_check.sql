-- Descriptive checks of group sizes and baseline variables.
SELECT
    group_name,
    COUNT(*) AS number_of_users,
    AVG(age) AS average_age,
    AVG(initial_balance_usd) AS average_initial_balance
FROM users
WHERE registration_date >= DATE '2023-11-01'
  AND registration_date < DATE '2023-11-22'
GROUP BY group_name
ORDER BY group_name;
