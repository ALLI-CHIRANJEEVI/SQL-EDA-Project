--explore all countries our customers are from
select distinct country from gold.dim_customers

--explore ALL Categories "The Major Divisions"
SELECT DISTINCT category, subcategory,product_name FROM gold.dim_products
ORDER BY 1,2,3