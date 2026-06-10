{{ config(materialized='table') }}

SELECT
    ROW_NUMBER() OVER (ORDER BY country) AS country_key,
    country AS country_name
FROM (
    SELECT DISTINCT country
    FROM {{ ref('stg_online_retail') }}
) c