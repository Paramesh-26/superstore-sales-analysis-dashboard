CREATE DATABASE superstore_project;
USE superstore_project;
CREATE TABLE superstore_orders (
    row_id INT,
    order_id VARCHAR(50),
    order_date VARCHAR(20),
    ship_date VARCHAR(20),
    ship_mode VARCHAR(50),
    customer_id VARCHAR(50),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    country_region VARCHAR(100),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name TEXT,
    sales DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(5,2),
    profit DECIMAL(10,2)
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/newsuperstore.csv'
INTO TABLE superstore_orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT * FROM superstore_orders
LIMIT 10;
SELECT ROUND(SUM(sales),2) AS total_sales
FROM superstore_orders;
SELECT ROUND(SUM(profit),2) AS total_profit
FROM superstore_orders;
SELECT category,
       SUM(sales) AS total_sales
FROM superstore_orders
GROUP BY category
ORDER BY total_sales DESC;
SELECT category,
       ROUND(SUM(sales),2) AS total_sales
FROM superstore_orders
GROUP BY category
ORDER BY total_sales DESC;
SELECT customer_name,
       ROUND(SUM(sales),2) AS total_sales
FROM superstore_orders
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;
SELECT region,
       ROUND(SUM(sales),2) AS total_sales
FROM superstore_orders
GROUP BY region
ORDER BY total_sales DESC;
SELECT product_name,
       ROUND(SUM(profit),2) AS total_profit
FROM superstore_orders
GROUP BY product_name
HAVING total_profit < 0
ORDER BY total_profit;
SELECT category,
       ROUND(SUM(profit),2) AS total_profit
FROM superstore_orders
GROUP BY category
ORDER BY total_profit DESC;
SELECT 
    MONTH(order_date) AS month_number,
    ROUND(SUM(sales),2) AS total_sales
FROM superstore_orders
GROUP BY MONTH(order_date)
ORDER BY month_number;
SELECT state_province,
       ROUND(SUM(sales),2) AS total_sales
FROM superstore_orders
GROUP BY state_province
ORDER BY total_sales DESC
LIMIT 10;
SELECT segment,
       ROUND(SUM(sales),2) AS total_sales,
       ROUND(SUM(profit),2) AS total_profit
FROM superstore_orders
GROUP BY segment
ORDER BY total_sales DESC;