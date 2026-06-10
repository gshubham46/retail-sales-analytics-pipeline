{{ config(materialized='table') }}

SELECT
    ROW_NUMBER() OVER (ORDER BY stock_code) AS product_key,
    stock_code,
    MAX(description) AS product_description
FROM {{ ref('stg_online_retail') }}
GROUP BY stock_code