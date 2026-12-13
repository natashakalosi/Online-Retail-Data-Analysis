-- Calculate overall business KPIs

SELECT
    ROUND(SUM(total_sales), 2) AS total_revenue,

    COUNT(DISTINCT invoice_no) AS total_orders,

    COUNT(DISTINCT customer_id) AS total_customers,

    COUNT(DISTINCT stock_code) AS unique_products,

    SUM(quantity) AS total_units_sold,

    COUNT(DISTINCT country) AS total_countries,

    ROUND(
        SUM(total_sales) / 
        NULLIF(COUNT(DISTINCT invoice_no), 0), 2
    ) AS average_order_value

FROM online_retail_sales;