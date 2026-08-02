-- Total customers
SELECT COUNT(DISTINCT(user_id)) AS total_customers FROM orders;

-- Total products
SELECT COUNT(*) AS total_products FROM products;

-- Total orders
SELECT COUNT(*) AS total_orders FROM orders;

-- Total departments
SELECT COUNT(*) AS total_departments FROM departments;

-- Total aisles
SELECT COUNT(*) AS total_aisles FROM aisles;

-- Average basket size
SELECT ROUND(AVG(products_per_order), 2) AS average_basket_size
FROM (
    SELECT order_id, COUNT(*) AS products_per_order FROM order_products
    GROUP BY order_id
) AS basket;

-- 20 most reordered products
SELECT product_name, COUNT(*) AS times_reordered FROM products
JOIN order_products ON order_products.product_id = products.product_id
WHERE reordered = 1
GROUP BY products.product_id, product_name 
ORDER BY times_reordered DESC
LIMIT 20;

-- Products never reordered
SELECT products.product_name, COUNT(*) AS total_purchases FROM products
JOIN order_products ON products.product_id = order_products.product_id
GROUP BY products.product_id, products.product_name
HAVING MAX(order_products.reordered) = 0;

-- 50 Customers with the most orders
SELECT user_id, MAX(order_number) AS total_orders FROM orders
GROUP BY user_id
ORDER BY total_orders DESC
LIMIT 50;

-- Average orders per customer
SELECT ROUND(AVG(total_orders), 2) AS average_orders_per_customer
FROM (
    SELECT user_id, MAX(order_number) AS total_orders FROM orders 
    GROUP BY user_id
) AS customer_orders;

-- 50 Customers with the largest baskets
SELECT orders.user_id, orders.order_id, COUNT(*) AS basket_size FROM orders
JOIN order_products ON orders.order_id = order_products.order_id
GROUP BY orders.user_id, orders.order_id
ORDER BY basket_size DESC
LIMIT 50;

-- Most popular departments
SELECT department, COUNT(products.product_id) AS total_purchases FROM departments
JOIN products ON products.department_id  = departments.department_id
JOIN order_products ON order_products.product_id = products.product_id
GROUP BY departments.department_id, departments.department
ORDER BY total_purchases DESC;

-- Least popular departments
SELECT department, COUNT(products.product_id) AS total_purchases FROM departments
JOIN products ON products.department_id  = departments.department_id
JOIN order_products ON order_products.product_id = products.product_id
GROUP BY department_id, department
ORDER BY total_purchases;

-- Average department items per order
SELECT departments.department,
    ROUND(COUNT(order_products.product_id) / COUNT(DISTINCT order_products.order_id), 2) AS avg_products_per_order
FROM departments
JOIN products ON products.department_id = departments.department_id
JOIN order_products ON order_products.product_id = products.product_id
GROUP BY departments.department
ORDER BY avg_products_per_order DESC;

-- Most popular aisles
SELECT aisle, COUNT(order_products.product_id) AS total_purchases, 
ROUND(
        COUNT(order_products.product_id) * 100.0 /
        (SELECT COUNT(*) FROM order_products), 2
    ) AS purchase_percentage
FROM aisles
JOIN products ON aisles.aisle_id  = products.aisle_id
JOIN order_products ON order_products.product_id = products.product_id
GROUP BY aisles.aisle_id, aisle
ORDER BY purchase_percentage DESC;

-- Average days between orders
SELECT ROUND(AVG(days_since_prior_order), 2) AS avg_days_between_orders FROM orders
WHERE days_since_prior_order IS NOT NULL;

-- Shopping time preferences
SELECT order_hour_of_day, COUNT(*) AS total_orders FROM orders
GROUP BY order_hour_of_day
ORDER BY total_orders DESC;

-- Weekend vs weekday shopping
SELECT
    CASE
        WHEN order_dow IN (0, 6) THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,
    COUNT(*) AS total_orders FROM orders
GROUP BY day_type
ORDER BY total_orders DESC;

-- Shopping periods
SELECT
    CASE
        WHEN order_hour_of_day BETWEEN 5 AND 11 THEN 'Morning'
        WHEN order_hour_of_day BETWEEN 12 AND 16 THEN 'Afternoon'
        WHEN order_hour_of_day BETWEEN 17 AND 20 THEN 'Evening'
        ELSE 'Night'
    END AS time_of_day,
    COUNT(*) AS total_orders
FROM orders
GROUP BY time_of_day
ORDER BY total_orders DESC;

-- Rank products by popularity
SELECT products.product_name, COUNT(order_products.product_id) AS total_purchases,
    DENSE_RANK() OVER (ORDER BY COUNT(order_products.product_id) DESC) AS product_rank
FROM products
JOIN order_products ON order_products.product_id = products.product_id
GROUP BY products.product_name, products.product_id
ORDER BY product_rank, product_name;

-- Rank departments
SELECT departments.department, COUNT(order_products.product_id) AS total_purchases,
    DENSE_RANK() OVER (ORDER BY COUNT(order_products.product_id) DESC) AS department_rank
FROM departments
JOIN products ON products.department_id = departments.department_id
JOIN order_products ON order_products.product_id = products.product_id
GROUP BY departments.department_id, departments.department
ORDER BY department_rank, department ;

-- Busiest weekdays
SELECT
    CASE order_dow
        WHEN 0 THEN 'Sunday'
        WHEN 1 THEN 'Monday'
        WHEN 2 THEN 'Tuesday'
        WHEN 3 THEN 'Wednesday'
        WHEN 4 THEN 'Thursday'
        WHEN 5 THEN 'Friday'
        WHEN 6 THEN 'Saturday'
    END AS weekday,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_dow
ORDER BY total_orders DESC;

-- Top 10 products in each department
WITH product_sales AS (
    SELECT departments.department, products.product_name, COUNT(*) AS total_purchases FROM departments
    JOIN products ON departments.department_id = products.department_id
    JOIN order_products ON products.product_id = order_products.product_id
    GROUP BY departments.department,departments.department_id ,products.product_id, products.product_name
)

SELECT department, product_name, total_purchases FROM (
    SELECT *, DENSE_RANK() OVER (
               PARTITION BY department
               ORDER BY total_purchases DESC
           ) AS ranking
    FROM product_sales
) ranked
WHERE ranking <= 10
ORDER BY department, ranking;

-- Ranking of shopping hours by popularity
WITH hourly_orders AS (
    SELECT
        order_hour_of_day,
        COUNT(*) AS total_orders
    FROM orders
    GROUP BY order_hour_of_day
)

SELECT
    order_hour_of_day,
    total_orders,
    DENSE_RANK() OVER (ORDER BY total_orders DESC) AS hour_rank
FROM hourly_orders
ORDER BY hour_rank, order_hour_of_day;