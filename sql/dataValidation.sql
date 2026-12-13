-- check total number of imported records
SELECT COUNT(*) AS total_rows
FROM online_retail_raw;

-- preview sample of dataset
SELECT *
FROM online_retail_raw
LIMIT 10;