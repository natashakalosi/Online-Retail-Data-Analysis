-- Post-cleaning data validation

SELECT
    COUNT(*) AS total_clean_rows,

    COUNT(*) - COUNT(customer_id)
        AS missing_customer_ids,

    COUNT(*) - COUNT(description)
        AS missing_descriptions,

    COUNT(*) - COUNT(DISTINCT online_retail_clean.*)
        AS duplicate_rows,

    COUNT(*) FILTER (WHERE invoice_no LIKE 'C%')
        AS cancelled_rows,

    COUNT(*) FILTER (WHERE quantity <= 0)
        AS invalid_quantities,

    COUNT(*) FILTER (WHERE unit_price <= 0)
        AS invalid_prices,

    MIN(invoice_date) AS first_transaction_date,
    MAX(invoice_date) AS last_transaction_date

FROM online_retail_clean;