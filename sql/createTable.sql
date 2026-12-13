CREATE TABLE online_retail_raw (
    invoice_no VARCHAR(20),
    stock_code VARCHAR(20),
    description TEXT,
    quantity INTEGER,
    invoice_date TIMESTAMP,
    unit_price NUMERIC(10,4),
    customer_id INTEGER,
    country VARCHAR(100)
);