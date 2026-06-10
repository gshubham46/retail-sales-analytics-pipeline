{{ config(materialized='table') }}

SELECT
    ROW_NUMBER() OVER (
        ORDER BY s.invoice_no, s.stock_code, s.invoice_date
    ) AS sales_key,
    s.invoice_no,
    dc.customer_key,
    dp.product_key,
    dco.country_key,
    dd.date_key,
    s.quantity,
    s.unit_price,
    s.sales_amount
FROM {{ ref('stg_online_retail') }} s
LEFT JOIN {{ ref('dim_customer') }} dc
    ON s.customer_id = dc.customer_id
LEFT JOIN {{ ref('dim_product') }} dp
    ON s.stock_code = dp.stock_code
LEFT JOIN {{ ref('dim_country') }} dco
    ON s.country = dco.country_name
LEFT JOIN {{ ref('dim_date') }} dd
    ON s.invoice_date::date = dd.full_date