-- SQL Reatails Sales Analysis - P1
SELECT * FROM sql_cx_live.`sql - retail sales analysis_utf`;
RENAME TABLE sql_cx_live.`sql - retail sales analysis_utf` 
TO sql_cx_live.p1_retail_sales;
CREATE DATABASE p1_retail_db;	

-- Create Table
DROP TABLE IF EXISTS p1_retail_db;
CREATE TABLE p1_retail_db
					 (
					transactions_id INT,
					sale_date DATE,
					sale_time TIME,
					customer_id INT,
					gender VARCHAR(15),
					age INT,
					category VARCHAR(15),
					quantiy	INT,
					price_per_unit FLOAT,
					cogs	FLOAT,
					total_sale FLOAT
                    );
     -- data cleaning               
	SELECT * FROM p1_retail_db;
    SELECT * FROM sql_cx_live.p1_retail_sales LIMIT 10;
    SELECT COUNT(*) FROM p1_retail_sales;
    
    SELECT * FROM p1_retail_db
    WHERE transactions_id IS NULL;
    
    SELECT * FROM p1_retail_db
    WHERE sale_date IS NULL;
    
   USE sql_cx_live;

SELECT * FROM p1_retail_sales
WHERE 
    `ï»¿transactions_id` IS NULL
    OR sale_date IS NULL
    OR sale_time IS NULL
    OR gender IS NULL
    OR category IS NULL
    OR quantiy IS NULL
    OR cogs IS NULL
    OR total_sale IS NULL
    OR price_per_unit IS NULL;
    --
    DELETE FROM p1_retail_sales
    WHERE
			`ï»¿transactions_id` IS NULL
    OR sale_date IS NULL
    OR sale_time IS NULL
    OR gender IS NULL
    OR category IS NULL
    OR quantiy IS NULL
    OR cogs IS NULL
    OR total_sale IS NULL
    OR price_per_unit IS NULL;
    
    
    USE sql_cx_live;

DELETE FROM p1_retail_sales
WHERE 
    `ï»¿transactions_id` IS NULL
    OR sale_date IS NULL
    OR sale_time IS NULL
    OR gender IS NULL
    OR category IS NULL
    OR quantiy IS NULL
    OR cogs IS NULL
    OR total_sale IS NULL
    OR price_per_unit IS NULL;
    
     
    
    -- data exploration 
    -- how many sales we have ?
    
    SELECT COUNT(*) AS  p1_retail_sales FROM p1_retail_sales;
    -- how many unique customers we have ?
    SELECT COUNT(DISTINCT customer_id) AS  p1_retail_sales FROM p1_retail_sales;
    -- how may category we have 
	SELECT DISTINCT category FROM p1_retail_sales;
    
    -- Data analysis & Bussiness key problem & Answers
    -- Q1. Write a SQL query to retrieve all columns for sales made on '2022-11-05:
    
    SELECT * FROM p1_retail_sales 
    WHERE sale_date = '2022-11-05';
    
    -- Q2. Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022:
    
SELECT * FROM p1_retail_sales
WHERE category = 'Clothing'
  AND quantiy >= 4  
  AND sale_date BETWEEN '2022-11-01' AND '2022-11-30';
  
-- Q3. Write a SQL query to calculate the total sales (total_sale) for each category.:
SELECT category , sum(total_sale) as net_sales, count(*) as total_orders FROM p1_retail_sales
group by category;

-- Q4. Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.:
SELECT ROUND(AVG(age),2) FROM p1_retail_sales
WHERE category = 'Beauty';

-- Q5. Write a SQL query to find all transactions where the total_sale is greater than 1000.:
SELECT *  FROM p1_retail_sales
WHERE total_sale > 1000;

-- Q6. Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.:
SELECT category , gender , count(*) as total_trans FROM p1_retail_sales
GROUP BY category , gender;

-- Q7. Write a SQL query to calculate the average sale for each month. Find out best selling month in each year:
-- Q7. Write a SQL query to calculate the average sale for each month. 
-- Find out best selling month in each year:

SELECT year,
month,
avg_sale
 FROM(
SELECT 
    YEAR(sale_date) AS year,
    MONTH(sale_date) AS month,
    AVG(total_sale) AS avg_sale,
    RANK() OVER(PARTITION BY YEAR(sale_date) ORDER BY AVG(total_sale) DESC) AS rank
FROM p1_retail_sales
GROUP BY YEAR(sale_date), MONTH(sale_date)
ORDER BY year ASC, avg_sale DESC  ) as t1
WHERE rank = 1;

-- Q8. *Write a SQL query to find the top 5 customers based on the highest total sales **:
SELECT customer_id , sum(total_sale) as 'total_sales'  FROM p1_retail_sales
GROUP BY customer_id
order by total_sales desc
LIMIT 5;

-- Q9.Write a SQL query to find the number of unique customers who purchased items from each category.:
SELECT category ,count(DISTINCT customer_id) as 'custm_id' FROM p1_retail_sales
group by category;

-- Q10. Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17)
WITH hourly_sale AS (
    SELECT *,
        CASE
            WHEN HOUR(sale_time) < 12 THEN 'Morning'
            WHEN HOUR(sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
            ELSE 'Evening'
        END AS shift
    FROM p1_retail_sales
)
SELECT 
    shift,
    COUNT(*) AS total_orders
FROM hourly_sale
GROUP BY shift;

-- END OF PROJECT