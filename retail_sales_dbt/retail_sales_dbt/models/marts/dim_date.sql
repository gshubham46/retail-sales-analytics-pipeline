{{ config(materialized='table') }}

SELECT
    ROW_NUMBER() OVER (ORDER BY invoice_date::date) AS date_key,
    invoice_date::date AS full_date,
    EXTRACT(YEAR FROM invoice_date) AS year,
    EXTRACT(MONTH FROM invoice_date) AS month,
    EXTRACT(QUARTER FROM invoice_date) AS quarter
FROM (
    SELECT DISTINCT invoice_date::date
    FROM {{ ref('stg_online_retail') }}
) d