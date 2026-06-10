-- Staging table for online retail data cleaning
drop table if exists stg_online_retail;

-- Creating table with cleaned data
create table stg_online_retail as 
select 
	invoice_no,
	stock_code,
	trim(description) as description,
	quantity,
	invoice_date,
	unit_price,
	customer_id,
	country,
	quantity * unit_price as sales_amount
from raw_online_retail
where invoice_no not like 'C%'
	and unit_price > 0
	and quantity >0;

-- Check the number of records in the cleaned staging table
select count(*) 
from stg_online_retail;
