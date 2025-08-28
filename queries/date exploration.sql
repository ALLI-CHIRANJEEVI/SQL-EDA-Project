--find the date of the first and last order
SELECT
MIN(order_date) AS first_order_date,
MAX(order_date) AS last_order_date,
DATEDIFF(month,MIN(order_date),MAX(order_date)) AS order_range
FROM gold.fact_sales

--find the youngest and oldest customer
SELECT
MIN(birthdate) AS oldest_birthdate,
DATEDIFF(year,MIN(birthdate),GETDATE()) AS oldest_age,
MAX(birthdate) AS youngest_birthdate,
DATEDIFF(year,MAX(birthdate),GETDATE()) AS youngest_age
FROM gold.dim_customers



-- Date Exploration (combined results)

-- First and last order date
SELECT 
    'Order Date Range' AS exploration_type,
    MIN(order_date) AS value1,
    MAX(order_date) AS value2,
    CAST(DATEDIFF(month, MIN(order_date), MAX(order_date)) AS VARCHAR) AS value3,
    NULL AS value4
FROM gold.fact_sales

UNION ALL

-- Youngest and oldest customer
SELECT
    'Customer Age Range' AS exploration_type,
    CAST(MIN(birthdate) AS VARCHAR) AS value1,
    CAST(MAX(birthdate) AS VARCHAR) AS value2,
    CAST(DATEDIFF(year, MIN(birthdate), GETDATE()) AS VARCHAR) AS value3,
    CAST(DATEDIFF(year, MAX(birthdate), GETDATE()) AS VARCHAR) AS value4
FROM gold.dim_customers;
