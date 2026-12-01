CREATE DATABASE retail_sales;
USE retail_sales;

CREATE TABLE sales (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(50),
    Quantity INT,
    Price DECIMAL(10,2),
    Sales DECIMAL(10,2)
);

INSERT INTO sales VALUES
(1, 'Mouse', 2, 599, 1198),
(2, 'Keyboard', 1, 899, 899),
(3, 'Bottle', 3, 299, 897),
(4, 'Notebook', 4, 199, 796),
(5, 'Lamp', 1, 1299, 1299);

SELECT * FROM sales;
USE retail_sales;

-- 1. Total Sales
SELECT SUM(Sales) AS Total_Sales
FROM sales;

-- 2. Total Orders
SELECT COUNT(*) AS Total_Orders
FROM sales;

-- 3. Total Products
SELECT COUNT(DISTINCT Product_Name) AS Total_Products
FROM sales;

-- 4. Best-Selling Product by Sales Amount
SELECT Product_Name, Sales
FROM sales
ORDER BY Sales DESC
LIMIT 1;

-- 5. Product-Wise Sales
SELECT Product_Name, SUM(Sales) AS Total_Sales
FROM sales
GROUP BY Product_Name
ORDER BY Total_Sales DESC;
USE retail_sales;
SELECT SUM(Sales) AS Total_Sales
FROM sales;
SELECT COUNT(*) AS Total_Orders
FROM sales;
SELECT COUNT(DISTINCT Product_Name) AS Total_Products
FROM sales;
SELECT Product_Name, Sales
FROM sales
ORDER BY Sales DESC
LIMIT 1;
SELECT Product_Name, SUM(Sales) AS Total_Sales
FROM sales
GROUP BY Product_Name
ORDER BY Total_Sales DESC;