-- 1. Top 10 products by revenue

SELECT
    stock_code,
    MAX(description) AS description,
    ROUND(SUM(total_sales), 2) AS revenue,
    SUM(quantity) AS units_sold
FROM online_retail_sales
GROUP BY stock_code
ORDER BY revenue DESC
LIMIT 10;


-- 2. Top 10 products by quantity sold

SELECT
    stock_code,
    MAX(description) AS description,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total_sales), 2) AS revenue
FROM online_retail_sales
GROUP BY stock_code
ORDER BY units_sold DESC
LIMIT 10;


-- 3. Top 10 products by number of orders

SELECT
    stock_code,
    MAX(description) AS description,
    COUNT(DISTINCT invoice_no) AS total_orders
FROM online_retail_sales
GROUP BY stock_code
ORDER BY total_orders DESC
LIMIT 10;


-- 4. Product performance (excluding selected non-product codes)

SELECT
    stock_code,
    MAX(description) AS description,
    ROUND(SUM(total_sales), 2) AS revenue,
    SUM(quantity) AS units_sold,
    COUNT(DISTINCT invoice_no) AS total_orders
FROM online_retail_sales
WHERE stock_code NOT IN ('POST', 'DOT', 'M')
GROUP BY stock_code
ORDER BY revenue DESC;


-- 5. Product revenue contribution (% of revenue after selected exclusions)

SELECT
    stock_code,
    MAX(description) AS description,
    ROUND(SUM(total_sales), 2) AS revenue,
    ROUND(
        100 * SUM(total_sales)
        / NULLIF(SUM(SUM(total_sales)) OVER (), 0),
        2
    ) AS revenue_percentage
FROM online_retail_sales
WHERE stock_code NOT IN ('POST', 'DOT', 'M')
GROUP BY stock_code
ORDER BY revenue DESC;
