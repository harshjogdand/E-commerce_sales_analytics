-- Find the total number of products.
SELECT COUNT(*) AS total_products FROM products;

-- Find the total quantity sold for each product.
SELECT p.product_id, p.product_name,
SUM(o.quantity) AS total_quantity
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity DESC;

-- Find the total revenue for each product.
SELECT p.product_id, p.product_name,
SUM(o.quantity * p.price * (1 - o.discount / 100)) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC;

-- Find the top 10 products by revenue.
SELECT p.product_id, p.product_name,
SUM(o.quantity * p.price * (1 - o.discount / 100)) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC
LIMIT 10;

-- Find the top 10 products by quantity sold.
SELECT p.product_id, p.product_name,
SUM(o.quantity) AS quantity_sold
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY quantity_sold DESC
LIMIT 10;

-- Find the number of products in each category.
SELECT category, COUNT(*) AS product_count
FROM products
GROUP BY category
ORDER BY product_count DESC;

-- Calculate revenue by product category.
SELECT p.category,
SUM(o.quantity * p.price * (1 - o.discount / 100)) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- Find the average product price for each category.
SELECT category, AVG(price) AS avg_price
FROM products
GROUP BY category
ORDER BY avg_price DESC;