# 📊 Retail Sales Analytics & Data Warehousing Pipeline

An end-to-end analytics project built using PostgreSQL, dbt, and Power BI to transform raw retail transaction data into a dimensional warehouse and business intelligence reporting layer.

This project uses the UCI Online Retail dataset containing over 541,000 transactions and demonstrates a modern analytics workflow: data profiling, cleaning, dimensional modeling, transformation with dbt, testing, documentation, and dashboard development.

---

## Business Problem

Retail businesses generate large volumes of transactional data, but raw sales records are often difficult to analyze directly.

The goal of this project was to build a reporting-ready data warehouse capable of answering questions such as:

* Which products generate the most revenue?
* Which customers contribute the highest sales?
* How does revenue change over time?
* What percentage of customers return and place multiple orders?
* Which countries generate the highest revenue?

---

## Solution Overview

The project follows a layered analytics architecture:

Raw Data → PostgreSQL → dbt Transformations → Star Schema → Power BI Dashboards

### Key Steps

1. Loaded raw retail transaction data into PostgreSQL.
2. Performed data profiling and quality assessment.
3. Removed cancelled orders, invalid quantities, and non-positive prices.
4. Built a staging layer using dbt.
5. Created dimension and fact tables using a star schema design.
6. Added dbt tests to validate data quality and key relationships.
7. Generated dbt documentation and lineage.
8. Built interactive Power BI dashboards for business reporting.

---

## Dataset

**Source:** UCI Online Retail Dataset

### Initial Data Profile

| Metric             | Value               |
| ------------------ | ------------------- |
| Raw Records        | 541,909             |
| Clean Records      | 530,100             |
| Distinct Customers | 4,339               |
| Distinct Products  | 3,921               |
| Countries          | 38                  |
| Date Range         | Dec 2010 – Dec 2011 |

### Data Cleaning Rules

Records were excluded if:

* Order was cancelled (`InvoiceNo` starts with `C`)
* Quantity ≤ 0
* Unit Price ≤ 0

Missing customer IDs were retained and assigned to an `UNKNOWN` customer segment to preserve revenue history.

---

## Data Warehouse Design

### Staging Layer

**stg_online_retail**

* Standardized customer identifiers
* Removed invalid transactions
* Calculated sales amount (`quantity × unit_price`)

### Dimension Tables

* `dim_customer`
* `dim_product`
* `dim_country`
* `dim_date`

### Fact Table

**fact_sales**

Contains transaction-level sales records linked to all dimensions through surrogate keys.

---

## dbt Implementation

### Models

```text
stg_online_retail
├── dim_customer
├── dim_product
├── dim_country
├── dim_date
└── fact_sales
```

### Data Tests

Implemented dbt tests for:

* Primary key uniqueness
* Not-null validation
* Fact table foreign key integrity

Result:

```text
PASS = 14
WARN = 0
ERROR = 0
```

### Lineage Graph

![dbt Lineage](images/Lineage_Graph.png)

---

## Dashboard Highlights

### Executive Overview

Tracks:

* Total Revenue
* Total Orders
* Total Customers
* Average Order Value
* Monthly Revenue Trend
* Revenue by Country
* Repeat Customer Percentage

![Executive Dashboard](images/Exrecutive_Summary.png)

---

### Product Analytics

Tracks:

* Top Products by Revenue
* Top Products by Units Sold
* Revenue Distribution Across Products
* Revenue per Product

![Product Analytics](images/Product_Performance.png)

---

### Customer Analytics

Tracks:

* Top Customers by Revenue
* Revenue per Customer
* Orders per Customer
* Repeat Customer Percentage
* Customer Revenue Distribution

![Customer Analytics](images/Customer_Insights.png)

---

## Key Business Insights

* Revenue exceeded **$10.6M** across the reporting period.
* Approximately **65.6%** of customers placed multiple orders.
* Revenue peaked during **November 2011**, suggesting strong seasonal demand.
* The **United Kingdom** generated the majority of sales revenue.
* A small group of customers contributed a disproportionately large share of revenue.

---

## Tech Stack

### Data Storage

* PostgreSQL

### Data Transformation

* dbt

### Analytics

* SQL

### Visualization

* Power BI

### Version Control

* Git
* GitHub

---

## Repository Structure

```text
retail-sales-analytics-pipeline/
│
├── images/
├── powerbi/
├── sql/
├── retail_sales_dbt/
├── README.md
└── .gitignore
```

---

## What This Project Demonstrates

* Data profiling and quality assessment
* SQL-based data transformation
* Dimensional modeling and star schema design
* Analytics engineering with dbt
* Automated testing and documentation
* Business intelligence dashboard development
* End-to-end analytics project delivery


