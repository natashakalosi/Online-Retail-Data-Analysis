-- Data Quality Assessment

SELECT
    COUNT(*) AS total_rows,

    -- Missing values
    COUNT(*) - COUNT(invoice_no) AS missing_invoice_numbers,
    COUNT(*) - COUNT(stock_code) AS missing_stock_codes,
    COUNT(*) - COUNT(description) AS missing_descriptions,
    COUNT(*) - COUNT(quantity) AS missing_quantities,
    COUNT(*) - COUNT(invoice_date) AS missing_invoice_dates,
    COUNT(*) - COUNT(unit_price) AS missing_unit_prices,
    COUNT(*) - COUNT(customer_id) AS missing_customer_ids,
    COUNT(*) - COUNT(country) AS missing_countries,

    -- Duplicate records
    COUNT(*) - COUNT(DISTINCT online_retail_raw.*) AS duplicate_rows,

    -- Cancelled transactions
    COUNT(*) FILTER (WHERE invoice_no LIKE 'C%') AS cancelled_rows,

    -- Quantity checks
    COUNT(*) FILTER (WHERE quantity < 0) AS negative_quantities,
    COUNT(*) FILTER (WHERE quantity = 0) AS zero_quantities,

    -- Unit price checks
    COUNT(*) FILTER (
        WHERE REPLACE(unit_price, ',', '.')::NUMERIC < 0
    ) AS negative_prices,

    COUNT(*) FILTER (
        WHERE REPLACE(unit_price, ',', '.')::NUMERIC = 0
    ) AS zero_prices

FROM online_retail_raw;