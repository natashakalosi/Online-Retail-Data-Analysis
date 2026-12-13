-- 1. Sales performance by country

SELECT
    country,
    ROUND(SUM(total_sales), 2) AS revenue,
    COUNT(DISTINCT invoice_no) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    SUM(quantity) AS units_sold
FROM online_retail_sales
GROUP BY country
ORDER BY revenue DESC;


-- 2. Revenue contribution by country

SELECT
    country,
    ROUND(SUM(total_sales), 2) AS revenue,
    ROUND(
        100.0 * SUM(total_sales) /
        SUM(SUM(total_sales)) OVER (), 2
    ) AS revenue_percentage
FROM online_retail_sales
GROUP BY country
ORDER BY revenue DESC;


-- 3. Average order value by country

SELECT
    country,
    COUNT(DISTINCT invoice_no) AS total_orders,
    ROUND(
        SUM(total_sales) /
        COUNT(DISTINCT invoice_no), 2
    ) AS average_order_value
FROM online_retail_sales
GROUP BY country
ORDER BY average_order_value DESC;


-- 4. Top 10 international markets excluding UK

SELECT
    country,
    ROUND(SUM(total_sales), 2) AS revenue,
    COUNT(DISTINCT invoice_no) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers
FROM online_retail_sales
WHERE country <> 'United Kingdom'
GROUP BY country
ORDER BY revenue DESC
LIMIT 10;