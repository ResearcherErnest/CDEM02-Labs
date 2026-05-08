-- Lab 2.1 Athena validation queries

SELECT *
FROM raw_data.test_customers
LIMIT 5;

SELECT order_id, customer_id, order_date, total_amount, status
FROM raw_data.test_orders
ORDER BY order_date DESC
LIMIT 5;

SELECT status, COUNT(*) AS order_count, SUM(total_amount) AS total_amount
FROM raw_data.test_orders
GROUP BY status
ORDER BY order_count DESC;
