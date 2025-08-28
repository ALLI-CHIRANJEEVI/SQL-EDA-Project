--explore all objects in the database
select * from INFORMATION_SCHEMA.TABLES

--explore all columns in the database
select * from INFORMATION_SCHEMA.COLUMNS

select * from INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME='dim_customers'



-- Explore all objects in the database
SELECT 
    'All Tables' AS result_type,
    TABLE_SCHEMA AS schema_name,
    TABLE_NAME AS object_name,
    TABLE_TYPE AS object_type
FROM INFORMATION_SCHEMA.TABLES

UNION ALL

-- Explore all columns in the database
SELECT 
    'All Columns',
    TABLE_SCHEMA,
    TABLE_NAME,
    COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS

UNION ALL

-- Explore columns for dim_customers
SELECT 
    'Columns in dim_customers',
    TABLE_SCHEMA,
    TABLE_NAME,
    COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME IN ('dim_customers','dim_products','fact_sales');
