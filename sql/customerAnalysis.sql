-- 1. Top 10 customers by revenue

SELECT
    customer_id,
    ROUND(SUM(total_sales), 2) AS revenue,
    COUNT(DISTINCT invoice_no) AS total_orders,
    SUM(quantity) AS units_purchased
FROM online_retail_sales
WHERE customer_id IS NOT NULL
GROUP BY customer_id
ORDER BY revenue DESC
LIMIT 10;


-- 2. Top 10 most frequent customers

SELECT
    customer_id,
    COUNT(DISTINCT invoice_no) AS total_orders,
    ROUND(SUM(total_sales), 2) AS revenue
FROM online_retail_sales
WHERE customer_id IS NOT NULL
GROUP BY customer_id
ORDER BY total_orders DESC
LIMIT 10;


-- 3. Customer purchasing behavior

SELECT
    customer_id,
    COUNT(DISTINCT invoice_no) AS total_orders,
    ROUND(SUM(total_sales), 2) AS total_spending,
    ROUND(
        SUM(total_sales) /
        COUNT(DISTINCT invoice_no), 2
    ) AS average_order_value,
    MIN(invoice_date) AS first_purchase,
    MAX(invoice_date) AS last_purchase
FROM online_retail_sales
WHERE customer_id IS NOT NULL
GROUP BY customer_id
ORDER BY total_spending DESC;


-- 4. Repeat customer rate

WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT invoice_no) AS total_orders
    FROM online_retail_sales
    WHERE customer_id IS NOT NULL
    GROUP BY customer_id
)

SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (
        WHERE total_orders = 1
    ) AS one_time_customers,
    COUNT(*) FILTER (
        WHERE total_orders > 1
    ) AS repeat_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE total_orders > 1
        ) / COUNT(*), 2
    ) AS repeat_customer_rate
FROM customer_orders;