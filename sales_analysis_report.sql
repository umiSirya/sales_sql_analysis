CREATE DATABASE sales;
USE sales;

SHOW TABLES;

SELECT COUNT(*) FROM sales_data_sample;
SELECT * FROM sales_data_sample LIMIT 10;

USE sales;

-- Get key columns only
SELECT ORDERNUMBER, QUANTITYORDERED, PRICEEACH, SALES, ORDERDATE, STATUS, PRODUCTLINE, CUSTOMERNAME, COUNTRY
FROM sales_data_sample;

-- Get only shipped orders
SELECT ORDERNUMBER, CUSTOMERNAME, SALES, STATUS
FROM sales_data_sample
WHERE STATUS = 'Shipped';

-- Get orders where sales amount is greater than $5000
SELECT ORDERNUMBER, CUSTOMERNAME, SALES, COUNTRY
FROM sales_data_sample
WHERE SALES > 5000;

-- Get orders from USA
SELECT ORDERNUMBER, CUSTOMERNAME, SALES, COUNTRY
FROM sales_data_sample
WHERE COUNTRY = 'USA';


--  ORDER BY

-- Sort orders by sales amount highest to lowest
SELECT ORDERNUMBER, CUSTOMERNAME, SALES, COUNTRY
FROM sales_data_sample
ORDER BY SALES DESC;

-- Sort orders by date oldest to newest
SELECT ORDERNUMBER, CUSTOMERNAME, ORDERDATE, SALES
FROM sales_data_sample
ORDER BY ORDERDATE ASC;

-- Sort by country then by sales descending
SELECT ORDERNUMBER, CUSTOMERNAME, COUNTRY, SALES
FROM sales_data_sample
ORDER BY COUNTRY ASC, SALES DESC;


-- GROUP BY & AGGREGATE FUNCTIONS

-- Total sales per country
SELECT COUNTRY, SUM(SALES) AS TotalRevenue
FROM sales_data_sample
GROUP BY COUNTRY
ORDER BY TotalRevenue DESC;

-- Total sales per product line
SELECT PRODUCTLINE, SUM(SALES) AS TotalRevenue, COUNT(*) AS TotalOrders
FROM sales_data_sample
GROUP BY PRODUCTLINE
ORDER BY TotalRevenue DESC;

-- Average order value per country
SELECT COUNTRY, AVG(SALES) AS AverageOrderValue, COUNT(*) AS NumberOfOrders
FROM sales_data_sample
GROUP BY COUNTRY
ORDER BY AverageOrderValue DESC;

-- Total quantity ordered per product line
SELECT PRODUCTLINE, SUM(QUANTITYORDERED) AS TotalQuantity
FROM sales_data_sample
GROUP BY PRODUCTLINE
ORDER BY TotalQuantity DESC;


-- HAVING
-- Countries with total revenue above $100,000
SELECT COUNTRY, SUM(SALES) AS TotalRevenue
FROM sales_data_sample
GROUP BY COUNTRY
HAVING TotalRevenue > 100000
ORDER BY TotalRevenue DESC;

-- Product lines with more than 500 orders
SELECT PRODUCTLINE, COUNT(*) AS TotalOrders
FROM sales_data_sample
GROUP BY PRODUCTLINE
HAVING TotalOrders > 500
ORDER BY TotalOrders DESC;

-- Customers with total spending above $50,000
SELECT CUSTOMERNAME, SUM(SALES) AS TotalSpent
FROM sales_data_sample
GROUP BY CUSTOMERNAME
HAVING TotalSpent > 50000
ORDER BY TotalSpent DESC;


--  JOINS

-- INNER JOIN style: Orders joined with customer summary
SELECT s.ORDERNUMBER, s.CUSTOMERNAME, s.SALES, s.PRODUCTLINE, cust.TotalSpent
FROM sales_data_sample s
INNER JOIN (
    SELECT CUSTOMERNAME, SUM(SALES) AS TotalSpent
    FROM sales_data_sample
    GROUP BY CUSTOMERNAME
) cust ON s.CUSTOMERNAME = cust.CUSTOMERNAME
ORDER BY cust.TotalSpent DESC;

-- LEFT JOIN style: All product lines with their order counts
SELECT s.PRODUCTLINE, s.ORDERNUMBER, s.SALES, prod.AvgSales
FROM sales_data_sample s
LEFT JOIN (
    SELECT PRODUCTLINE, AVG(SALES) AS AvgSales
    FROM sales_data_sample
    GROUP BY PRODUCTLINE
) prod ON s.PRODUCTLINE = prod.PRODUCTLINE
ORDER BY prod.AvgSales DESC;

-- RIGHT JOIN style: Country totals with individual orders
SELECT s.ORDERNUMBER, s.CUSTOMERNAME, s.SALES, ctry.CountryTotal
FROM sales_data_sample s
RIGHT JOIN (
    SELECT COUNTRY, SUM(SALES) AS CountryTotal
    FROM sales_data_sample
    GROUP BY COUNTRY
) ctry ON s.COUNTRY = ctry.COUNTRY
ORDER BY ctry.CountryTotal DESC;


--  SUBQUERIES

-- Find orders above the average sales amount
SELECT ORDERNUMBER, CUSTOMERNAME, SALES, COUNTRY
FROM sales_data_sample
WHERE SALES > (SELECT AVG(SALES) FROM sales_data_sample)
ORDER BY SALES DESC;

-- Find the top selling product line
SELECT PRODUCTLINE, SUM(SALES) AS TotalRevenue
FROM sales_data_sample
WHERE PRODUCTLINE = (
    SELECT PRODUCTLINE
    FROM sales_data_sample
    GROUP BY PRODUCTLINE
    ORDER BY SUM(SALES) DESC
    LIMIT 1
)
GROUP BY PRODUCTLINE;

-- Find customers who have placed more orders than average
SELECT CUSTOMERNAME, COUNT(*) AS TotalOrders
FROM sales_data_sample
GROUP BY CUSTOMERNAME
HAVING TotalOrders > (
    SELECT AVG(OrderCount)
    FROM (
        SELECT COUNT(*) AS OrderCount
        FROM sales_data_sample
        GROUP BY CUSTOMERNAME
    ) AS CustomerOrders
)
ORDER BY TotalOrders DESC;

-- Rank customers by total spending
SELECT CUSTOMERNAME, COUNTRY,
    SUM(SALES) AS TotalSpent,
    RANK() OVER (ORDER BY SUM(SALES) DESC) AS SpendingRank
FROM sales_data_sample
GROUP BY CUSTOMERNAME, COUNTRY;

-- Row number for each order per customer by date
SELECT ORDERNUMBER, CUSTOMERNAME, ORDERDATE, SALES,
    ROW_NUMBER() OVER (PARTITION BY CUSTOMERNAME ORDER BY ORDERDATE) AS OrderNumber
FROM sales_data_sample;

-- Rank customers by spending within each country
SELECT CUSTOMERNAME, COUNTRY,
    SUM(SALES) AS TotalSpent,
    RANK() OVER (PARTITION BY COUNTRY ORDER BY SUM(SALES) DESC) AS RankInCountry
FROM sales_data_sample
GROUP BY CUSTOMERNAME, COUNTRY;


--  BUSINESS QUESTIONS

-- Top 10 customers by total revenue
SELECT CUSTOMERNAME, COUNTRY,
    SUM(SALES) AS TotalRevenue,
    COUNT(*) AS TotalOrders
FROM sales_data_sample
GROUP BY CUSTOMERNAME, COUNTRY
ORDER BY TotalRevenue DESC
LIMIT 10;

-- Revenue trend by year
SELECT YEAR(STR_TO_DATE(ORDERDATE, '%m/%d/%Y %H:%i')) AS Year,
    SUM(SALES) AS TotalRevenue,
    COUNT(*) AS TotalOrders
FROM sales_data_sample
GROUP BY Year
ORDER BY Year ASC;

-- Revenue trend by month
SELECT YEAR(STR_TO_DATE(ORDERDATE, '%m/%d/%Y %H:%i')) AS Year,
    MONTH(STR_TO_DATE(ORDERDATE, '%m/%d/%Y %H:%i')) AS Month,
    SUM(SALES) AS MonthlyRevenue
FROM sales_data_sample
GROUP BY Year, Month
ORDER BY Year ASC, Month ASC;

-- Best performing product lines
SELECT PRODUCTLINE,
    SUM(SALES) AS TotalRevenue,
    COUNT(*) AS TotalOrders,
    AVG(SALES) AS AverageOrderValue,
    SUM(QUANTITYORDERED) AS TotalQuantitySold
FROM sales_data_sample
GROUP BY PRODUCTLINE
ORDER BY TotalRevenue DESC;

-- Order status breakdown
SELECT STATUS, COUNT(*) AS TotalOrders, SUM(SALES) AS TotalRevenue
FROM sales_data_sample
GROUP BY STATUS
ORDER BY TotalOrders DESC;

-- Revenue per customer by country
SELECT COUNTRY,
    COUNT(DISTINCT CUSTOMERNAME) AS TotalCustomers,
    SUM(SALES) AS TotalRevenue,
    SUM(SALES) / COUNT(DISTINCT CUSTOMERNAME) AS RevenuePerCustomer
FROM sales_data_sample
GROUP BY COUNTRY
ORDER BY RevenuePerCustomer DESC;

-- Top 10 best selling products (by product code)
SELECT PRODUCTCODE, PRODUCTLINE,
    SUM(QUANTITYORDERED) AS TotalQuantitySold,
    SUM(SALES) AS TotalRevenue
FROM sales_data_sample
GROUP BY PRODUCTCODE, PRODUCTLINE
ORDER BY TotalRevenue DESC
LIMIT 10;

-- Customer purchasing behavior
SELECT CUSTOMERNAME, COUNTRY,
    COUNT(*) AS NumberOfOrders,
    SUM(SALES) AS TotalSpent,
    AVG(SALES) AS AverageOrderValue,
    MIN(SALES) AS SmallestOrder,
    MAX(SALES) AS LargestOrder
FROM sales_data_sample
GROUP BY CUSTOMERNAME, COUNTRY
ORDER BY TotalSpent DESC;