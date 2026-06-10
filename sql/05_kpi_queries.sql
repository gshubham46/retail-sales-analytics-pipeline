SELECT 
    ROUND(SUM(sales_amount), 2) AS total_revenue
FROM fact_sales;

SELECT
    COUNT(DISTINCT invoice_no) AS total_orders
FROM fact_sales;

-- 3. Total Customers

SELECT
    COUNT(DISTINCT customer_key) AS total_customers
FROM fact_sales;

-- 4. Average Order Value

SELECT
    ROUND(
        SUM(sales_amount) / COUNT(DISTINCT invoice_no),
        2
    ) AS average_order_value
FROM fact_sales;

-- 5. Top 10 Products by Revenue

SELECT
    dp.product_description,
    ROUND(SUM(fs.sales_amount), 2) AS revenue
FROM fact_sales fs
JOIN dim_product dp
    ON fs.product_key = dp.product_key
GROUP BY dp.product_description
ORDER BY revenue DESC
LIMIT 10;

-- 6. Top Countries by Revenue

SELECT
    dc.country_name,
    ROUND(SUM(fs.sales_amount), 2) AS revenue
FROM fact_sales fs
JOIN dim_country dc
    ON fs.country_key = dc.country_key
GROUP BY dc.country_name
ORDER BY revenue DESC;

SELECT
    dd.year,
    dd.month,
    ROUND(SUM(fs.sales_amount), 2) AS revenue
FROM fact_sales fs
JOIN dim_date dd
    ON fs.date_key = dd.date_key
GROUP BY
    dd.year,
    dd.month
ORDER BY
    dd.year,
    dd.month;

-- Revenue Formula
-- sales_amount = quantity * unit_price


SELECT
    dc.customer_id,
    ROUND(SUM(fs.sales_amount),2) AS revenue
FROM fact_sales fs
JOIN dim_customer dc
    ON fs.customer_key = dc.customer_key
WHERE dc.customer_id <> 'UNKNOWN'
GROUP BY dc.customer_id
ORDER BY revenue DESC
LIMIT 10;
SELECT
    dco.country_name,
    ROUND(SUM(fs.sales_amount), 2) AS revenue
FROM fact_sales fs
JOIN dim_country dco
    ON fs.country_key = dco.country_key
GROUP BY dco.country_name
ORDER BY revenue DESC;

SELECT
    COUNT(*) AS repeat_customers
FROM (
    SELECT customer_key
    FROM fact_sales
    GROUP BY customer_key
    HAVING COUNT(DISTINCT invoice_no) > 1
) t;

SELECT
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM dim_customer),
        2
    ) AS repeat_customer_percentage
FROM (
    SELECT customer_key
    FROM fact_sales
    GROUP BY customer_key
    HAVING COUNT(DISTINCT invoice_no) > 1
) t;

SELECT
    DATE_TRUNC('month', dd.full_date) AS month,
    COUNT(DISTINCT fs.invoice_no) AS orders,
    ROUND(SUM(fs.sales_amount),2) AS revenue
FROM fact_sales fs
JOIN dim_date dd
    ON fs.date_key = dd.date_key
GROUP BY 1
ORDER BY 1;ok