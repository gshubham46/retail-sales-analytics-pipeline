{{ config(materialized='table') }}

SELECT
    invoice_no,
    stock_code,
    TRIM(description) AS description,
    quantity,
    invoice_date,
    unit_price,
    COALESCE(NULLIF(customer_id, ''), 'UNKNOWN') AS customer_id,
    country,
    quantity * unit_price AS sales_amount
FROM {{ source('retail', 'raw_online_retail') }}
WHERE invoice_no NOT LIKE 'C%'
  AND quantity > 0
  AND unit_price > 0