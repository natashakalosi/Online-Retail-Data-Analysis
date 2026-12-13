-- Create an analytical view with calculated columns

CREATE VIEW online_retail_sales AS
SELECT
    *,
    quantity * unit_price AS total_sales,
    EXTRACT(YEAR FROM invoice_date) AS invoice_year,
    EXTRACT(MONTH FROM invoice_date) AS invoice_month,
    TO_CHAR(invoice_date, 'YYYY-MM') AS year_month,
    TO_CHAR(invoice_date, 'FMDay') AS day_of_week,
    EXTRACT(HOUR FROM invoice_date) AS invoice_hour
FROM online_retail_clean;