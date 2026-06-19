-- Total Revenue
SELECT ROUND(SUM(payment_value),2) AS total_revenue
FROM order_payments;

-- Monthly Revenue
SELECT DATE_TRUNC('month', o.order_purchase_timestamp) AS month,
SUM(op.payment_value) AS revenue
FROM orders o
JOIN order_payments op ON o.order_id = op.order_id
GROUP BY month
ORDER BY month;

-- Revenue by Category
SELECT p.product_category_name,
SUM(oi.price) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY revenue DESC;
