-- Create a cleaned dataset for sales analysis

CREATE TABLE online_retail_clean AS
SELECT DISTINCT
    invoice_no,
    stock_code,
    TRIM(description) AS description,
    quantity,
    TO_TIMESTAMP(invoice_date, 'DD/MM/YYYY HH24:MI')
        ::TIMESTAMP AS invoice_date,
    REPLACE(unit_price, ',', '.')::NUMERIC(10,4)
        AS unit_price,
    customer_id,
    country
FROM online_retail_raw
WHERE invoice_no NOT LIKE 'C%'
    AND quantity > 0
    AND REPLACE(unit_price, ',', '.')::NUMERIC > 0;