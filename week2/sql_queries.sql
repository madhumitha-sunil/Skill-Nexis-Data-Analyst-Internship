-- 1. Top 10 customers by total spending
SELECT customer_name,
       COUNT(*) AS num_orders,
       SUM(total_price) AS total_spent
FROM sales
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 10;

-- 2. Overall average order value
SELECT ROUND(AVG(total_price), 2) AS avg_order_value
FROM sales;

-- 3. Average order value per customer
SELECT customer_name,
       ROUND(AVG(total_price), 2) AS avg_order_value
FROM sales
GROUP BY customer_name
ORDER BY avg_order_value DESC;

-- 4. Customers above the overall average (subquery)
SELECT customer_name,
       ROUND(AVG(total_price), 2) AS avg_order_value
FROM sales
GROUP BY customer_name
HAVING AVG(total_price) > (SELECT AVG(total_price) FROM sales)
ORDER BY avg_order_value DESC;

-- 5. Order size labels (CASE statement)
SELECT order_id, customer_name, total_price,
       CASE
           WHEN total_price >= 10000 THEN 'Large'
           WHEN total_price >= 3000 THEN 'Medium'
           ELSE 'Small'
       END AS order_size
FROM sales;
