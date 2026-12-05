-- Task 7 – Advanced SQL Queries
-- Find customers whose total spending is greater than the average customer spending.
WITH customer_revenue AS (
SELECT o.customer_id,
SUM(o.quantity * p.price * (1 - o.discount / 100)) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY o.customer_id
)
SELECT *
FROM customer_revenue
WHERE revenue > (SELECT AVG(revenue) FROM customer_revenue)
ORDER BY revenue DESC;

-- Find products whose revenue is greater than the average product revenue.
WITH product_revenue AS (
SELECT p.product_id, p.product_name,
SUM(o.quantity * p.price * (1 - o.discount / 100)) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
)
SELECT *
FROM product_revenue
WHERE revenue > (SELECT AVG(revenue) FROM product_revenue)
ORDER BY revenue DESC;

-- Rank products based on revenue using a window function.
SELECT product_id, product_name, revenue,
RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
FROM (
SELECT p.product_id, p.product_name,
SUM(o.quantity * p.price * (1 - o.discount / 100)) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
) x;

-- Rank customers based on total revenue.
SELECT customer_id, revenue,
RANK() OVER (ORDER BY revenue DESC) AS customer_rank
FROM (
SELECT o.customer_id,
SUM(o.quantity * p.price * (1 - o.discount / 100)) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY o.customer_id
) x;

-- Calculate each product's percentage contribution to total revenue.
WITH product_revenue AS (
SELECT p.product_id, p.product_name,
SUM(o.quantity * p.price * (1 - o.discount / 100)) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
)
SELECT product_id, product_name, revenue,
100 * revenue / SUM(revenue) OVER () AS revenue_percentage
FROM product_revenue
ORDER BY revenue DESC;

-- Find the highest-revenue product in each category.
WITH product_revenue AS (
SELECT p.category, p.product_id, p.product_name,
SUM(o.quantity * p.price * (1 - o.discount / 100)) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category, p.product_id, p.product_name
),
ranked AS (
SELECT *,
RANK() OVER (PARTITION BY category ORDER BY revenue DESC) AS rnk
FROM product_revenue
)
SELECT category, product_id, product_name, revenue
FROM ranked
WHERE rnk = 1;

-- Find the top 3 products in each category.
WITH product_revenue AS (
SELECT p.category, p.product_id, p.product_name,
SUM(o.quantity * p.price * (1 - o.discount / 100)) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category, p.product_id, p.product_name
),
ranked AS (
SELECT *,
ROW_NUMBER() OVER (
PARTITION BY category
ORDER BY revenue DESC
) AS rn
FROM product_revenue
)
SELECT category, product_id, product_name, revenue
FROM ranked
WHERE rn <= 3
ORDER BY category, revenue DESC;

-- Calculate cumulative revenue over time.
WITH monthly_revenue AS (
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,
SUM(o.quantity * p.price * (1 - o.discount / 100)) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT month, revenue,
SUM(revenue) OVER (ORDER BY month) AS cumulative_revenue
FROM monthly_revenue
ORDER BY month;

-- Use a CTE to calculate customer-level revenue.
WITH customer_revenue AS (
SELECT o.customer_id,
SUM(o.quantity * p.price * (1 - o.discount / 100)) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY o.customer_id
)
SELECT * FROM customer_revenue
ORDER BY revenue DESC;

-- Use a CTE to identify repeat customers.
WITH customer_orders AS (
SELECT customer_id,
COUNT(DISTINCT order_id) AS order_count
FROM orders
GROUP BY customer_id
)
SELECT *
FROM customer_orders
WHERE order_count > 1
ORDER BY order_count DESC;

-- Use ROW_NUMBER() to rank products.
SELECT product_id, product_name, revenue,
ROW_NUMBER() OVER (ORDER BY revenue DESC) AS row_num
FROM (
SELECT p.product_id, p.product_name,
SUM(o.quantity * p.price * (1 - o.discount / 100)) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
) x;

-- Use RANK() or DENSE_RANK() to rank customers/products.
SELECT customer_id, revenue,
DENSE_RANK() OVER (ORDER BY revenue DESC) AS customer_rank
FROM (
SELECT o.customer_id,
SUM(o.quantity * p.price * (1 - o.discount / 100)) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY o.customer_id
) x;

-- Use LAG() to compare monthly revenue with the previous month.
WITH monthly_revenue AS (
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,
SUM(o.quantity * p.price * (1 - o.discount / 100)) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT month, revenue,
LAG(revenue) OVER (ORDER BY month) AS previous_month_revenue
FROM monthly_revenue
ORDER BY month;