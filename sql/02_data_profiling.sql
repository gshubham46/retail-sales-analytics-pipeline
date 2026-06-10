-- DATA PROFILING

-- Total rows

SELECT COUNT(*) AS total_rows
FROM raw_online_retail;

-- Cancelled orders

SELECT COUNT(*) AS cancelled_orders
FROM raw_online_retail
WHERE invoice_no LIKE 'C%';

-- Negative quantity rows

SELECT COUNT(*) AS negative_quantity_rows
FROM raw_online_retail
WHERE quantity < 0;

-- Missing customer ids imported as blank strings

SELECT COUNT(*)
FROM raw_online_retail
WHERE customer_id = '';

-- Missing descriptions imported as blank strings

SELECT COUNT(*)
FROM raw_online_retail
WHERE description = '';

-- Distinct customers

SELECT COUNT(DISTINCT customer_id)
FROM raw_online_retail;

-- Distinct products

SELECT COUNT(DISTINCT stock_code)
FROM raw_online_retail;

-- Distinct countries

SELECT COUNT(DISTINCT country)
FROM raw_online_retail;

-- Date range

SELECT MIN(invoice_date),
       MAX(invoice_date)
FROM raw_online_retail;

-- Negetive Unit Price
SELECT COUNT(*)
FROM raw_online_retail
WHERE unit_price <= 0;

-- Min and Max Unit Price
SELECT MIN(unit_price),
       MAX(unit_price)
FROM raw_online_retail;