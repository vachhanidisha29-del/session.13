-- Q1
CREATE DATABASE upi_payments_db;
USE hrdb;
CREATE TABLE payments (
payment_id INT PRIMARY KEY,
sender_handle VARCHAR(100),
merchant_category VARCHAR(50),
amount_inr DECIMAL(10,2),
paid_on DATE
);

-- Q2

SELECT
payment_id,
sender_handle,
merchant_category,
amount_inr,
paid_on,

ROUND(AVG(amount_inr) OVER (), 2) AS overall_avg,

ROUND(
	amount_inr - AVG(amount_inr) OVER (),2
) AS diff_from_avg

FROM payments;

-- Q3
SELECT
payment_id,
sender_handle,
merchant_category,
amount_inr,

ROUND(
AVG(amount_inr) OVER (
PARTITION BY merchant_category), 2
) AS category_avg,

SUM(amount_inr) OVER (
PARTITION BY merchant_category
) AS category_total,

ROUND(
amount_inr * 100.0 /
SUM(amount_inr) OVER (
PARTITION BY merchant_category), 2
) AS category_share_pct

FROM payments;

-- Q4

SELECT
sender_handle,
paid_on,
amount_inr,

SUM(amount_inr) OVER (
PARTITION BY sender_handle
ORDER BY paid_on, payment_id
ROWS BETWEEN UNBOUNDED PRECEDING
AND CURRENT ROW
) running_total_inr

FROM payments
ORDER BY sender_handle, paid_on, payment_id;