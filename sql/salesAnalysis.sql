-- 1. Monthly sales performance

SELECT
    year_month,
    ROUND(SUM(total_sales), 2) AS revenue,
    COUNT(DISTINCT invoice_no) AS total_orders,
    SUM(quantity) AS units_sold
FROM online_retail_sales
GROUP BY year_month
ORDER BY year_month;


-- 2. Monthly revenue growth

WITH monthly_sales AS (
    SELECT
        year_month,
        SUM(total_sales) AS revenue
    FROM online_retail_sales
    GROUP BY year_month
)

SELECT
    year_month,
    ROUND(revenue, 2) AS revenue,
    ROUND(
        100 * (revenue - LAG(revenue) OVER (ORDER BY year_month))
        / NULLIF(LAG(revenue) OVER (ORDER BY year_month), 0),
        2
    ) AS growth_percentage
FROM monthly_sales
ORDER BY year_month;


-- 3. Sales performance by country

SELECT
    country,
    ROUND(SUM(total_sales), 2) AS revenue,
    COUNT(DISTINCT invoice_no) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers
FROM online_retail_sales
GROUP BY country
ORDER BY revenue DESC;


-- 4. Top 10 product codes by revenue

SELECT
    stock_code,
    MAX(description) AS description,
    ROUND(SUM(total_sales), 2) AS revenue,
    SUM(quantity) AS units_sold
FROM online_retail_sales
GROUP BY stock_code
ORDER BY revenue DESC
LIMIT 10;


-- 5. Sales by day of the week

SELECT
    day_of_week,
    ROUND(SUM(total_sales), 2) AS revenue,
    COUNT(DISTINCT invoice_no) AS total_orders
FROM online_retail_sales
GROUP BY
    day_of_week,
    EXTRACT(ISODOW FROM invoice_date)
ORDER BY EXTRACT(ISODOW FROM invoice_date);


-- 6. Sales by hour

SELECT
    invoice_hour,
    ROUND(SUM(total_sales), 2) AS revenue,
    COUNT(DISTINCT invoice_no) AS total_orders
FROM online_retail_sales
GROUP BY invoice_hour
ORDER BY invoice_hour;