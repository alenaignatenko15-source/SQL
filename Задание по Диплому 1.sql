CREATE DATABASE customer_analysis;
USE customer_analysis;
SELECT * FROM customer_info LIMIT 5;
USE finalproject;
show tables;
describe customer;
describe transactions;
describe customers;

# 1. Список клиентов с непрерывной историей за год
SELECT t.ID_client,
COUNT(DISTINCT DATE_FORMAT(t.date_new, '%Y-%m')) AS active_months,
ROUND(SUM(t.Sum_payment) /
COUNT(DISTINCT t.id_check), 2) AS avg_check,
ROUND(SUM(t.Sum_payment) / 12, 2) AS avg_month_sum,
COUNT(DISTINCT t.id_check) AS total_operations
FROM transactions t
WHERE t.date_new BETWEEN '2015-06-01' AND '2016-06-01'
GROUP BY t.ID_client
HAVING active_months = 12;

# 2. а) Средняя сумма чека в месяц
SELECT DATE_FORMAT(date_new, '%Y-%m') AS month_,
ROUND(
        SUM(Sum_payment) /
        COUNT(DISTINCT id_check),
    2) AS avg_check
FROM transactions
GROUP BY month_;
# b)
SELECT DATE_FORMAT(date_new, '%Y-%m') AS month_,
COUNT(DISTINCT id_check) AS operations_count
FROM transactions
GROUP BY month_;
# c)
SELECT DATE_FORMAT(date_new, '%Y-%m') AS month_,
COUNT(DISTINCT ID_client) AS clients_count
FROM transactions
GROUP BY month_;
# d)
SELECT DATE_FORMAT(date_new, '%Y-%m') AS month_,
ROUND(COUNT(DISTINCT id_check) * 100.0 /
	 (SELECT COUNT(DISTINCT id_check) FROM transactions),
    2) AS operations_share_percent,
ROUND(SUM(Sum_payment) * 100.0 /
	  (SELECT SUM(Sum_payment) FROM transactions),
    2) AS payment_share_percent
FROM transactions
GROUP BY month_;
# e)
SELECT
DATE_FORMAT(t.date_new, '%Y-%m') AS month_, c.Gender,
COUNT(DISTINCT t.ID_client) AS clients_count,
ROUND(SUM(t.Sum_payment), 2) AS total_spent
FROM transactions t
JOIN customers c
ON t.ID_client = c.Id_client
GROUP BY month_, c.Gender;
# 3. Возрастные группы клиентов
SELECT
CASE
    WHEN Age IS NULL THEN 'No Age Info'
    WHEN Age BETWEEN 0 AND 9 THEN '0-9'
    WHEN Age BETWEEN 10 AND 19 THEN '10-19'
    WHEN Age BETWEEN 20 AND 29 THEN '20-29'
    WHEN Age BETWEEN 30 AND 39 THEN '30-39'
    WHEN Age BETWEEN 40 AND 49 THEN '40-49'
    WHEN Age BETWEEN 50 AND 59 THEN '50-59'
    WHEN Age BETWEEN 60 AND 69 THEN '60-69'
    ELSE '70+'
END AS age_group,
COUNT(DISTINCT t.ID_client) AS clients_count,
COUNT(DISTINCT t.id_check) AS operations_count,
ROUND(SUM(t.Sum_payment), 2) AS total_sum,
ROUND(AVG(t.Sum_payment), 2) AS avg_payment
FROM transactions t
JOIN customers c
ON t.ID_client = c.Id_client
GROUP BY age_group
ORDER BY age_group;