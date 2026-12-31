create database sales_analysis;
use sales_analysis;

USE sales_analysis;
select * from superstore_sales;
select count(*) from superstore_sales;
select customer_name from superstore_sales;
SELECT DISTINCT Category
FROM superstore_sales;
select * from superstore_sales where sales >1000;
select sales from superstore_sales where sales >1000;
select * from superstore_sales;
select category,sub_category,profit from superstore_sales where profit<0;
select category,sub_category,profit,sales from superstore_sales where sales>500 and profit>100;
SELECT *
FROM superstore_sales
WHERE Category = 'Technology'
OR Category = 'Furniture';
select sales from superstore_sales order by sales desc;
select sales from superstore_sales order by sales desc;
select sales from superstore_sales order by sales desc limit 10;
select sum(sales)from superstore_sales;
select sum(sales) as total_sales from superstore_sales;
select avg(sales) as average_sales from superstore_sales;
select count(sales) from superstore_sales;
select count(*) from superstore_sales;
SELECT COUNT(Customer_Name) AS Customer_Count
FROM superstore_sales;
select min(sales) from superstore_sales;
select max(sales) from superstore_sales;
SELECT
    SUM(Sales) AS Total_Sales,
    AVG(Sales) AS Average_Sales,
    MIN(Sales) AS Minimum_Sales,
    MAX(Sales) AS Maximum_Sales
 
FROM superstore_sales;
SELECT
    SUM(Sales) AS Total_Sales,
    AVG(Sales) AS Average_Sales,
    MIN(Sales) AS Minimum_Sales,
    MAX(Sales) AS Maximum_Sales,
    COUNT(*) AS Total_Records
FROM superstore_sales;
SELECT Category, SUM(Sales) AS Total_Sales
FROM superstore_sales
GROUP BY Category;
SELECT Category, SUM(Sales) AS Total_Sales
FROM superstore_sales;
select category,sum(profit) from superstore_sales group by category;
SELECT Category, COUNT(*) AS Total_Records
FROM superstore_sales
GROUP BY Category;
select category,count(category) from superstore_sales group by category;
select segment,avg(sales) from superstore_sales ;
select category,sum(sales) from superstore_sales group by category having sum(sales)>100000;
#Show segments whose average sales are greater than 300.
select segment,avg(sales) from superstore_sales group by segment having avg(sales)>300;
SELECT Segment, AVG(Sales) AS Average_Sales

GROUP BY Segment
HAVING AVG(Sales) > 300;
#Show regions where total profit is greater than 5,000.
select region,sum(profit) from superstore_sales group by region having sum(profit)>5000;
select region,sum(profit) from superstore_sales where sales>500 group by region having sum(profit)>50000;
select customer_name,sales,profit, case when profit>0 then'profit' when profit<0 then'loss' end as profit_status from superstore_sales;
select customer_name,sales, case when sales >1000 then 'high' when sales>500 then 'medium' else 'loss' end as sales_status from superstore_sales;
SELECT
    SUM(CASE
        WHEN Sales > 1000 THEN Sales
        ELSE 0
    END) AS High_Sales_Total,

    SUM(CASE
        WHEN Sales <= 1000 THEN Sales
        ELSE 0
    END) AS Low_Sales_Total

FROM superstore_sales;
select customer_name,profit, case when profit>500 then 'goodprofit' else 'badprofit' end as profit_status from superstore_sales;
DESCRIBE superstore_sales;
SELECT
    YEAR(Order_Date) 
FROM superstore_sales;
SELECT
    YEAR(Order_Date) AS Order_Year
FROM superstore_sales;
SELECT Order_Date
FROM superstore_sales
LIMIT 10;
SELECT MIN(Order_Date)
FROM superstore_sales;
SELECT Order_Date, COUNT(*) AS Total_Orders
FROM superstore_sales
GROUP BY Order_Date
ORDER BY Order_Date;
SELECT text(Order_Date) AS Order_Year
FROM superstore_sales;
SELECT DISTINCT Order_Date
FROM superstore_sales
LIMIT 10;
ALTER TABLE superstore_sales
ADD COLUMN Order_Date_Converted DATE;
UPDATE superstore_sales
 SET Order_Date_Converted =
STR_TO_DATE(Order_Date, '%d-%m-%Y');
SELECT *
FROM superstore_sales
WHERE Profit IS NULL;
SELECT *
FROM superstore_sales
WHERE Profit IS NOT NULL;
SELECT COUNT(*)
FROM superstore_sales
WHERE Order_Date IS NULL;
SELECT
Customer_Name,
UPPER(Customer_Name) AS Upper_Name
FROM superstore_sales;
select customer_name,lower(customer_name) from superstore_sales;
SELECT
CONCAT(Customer_Name, ' - ', Region) AS Customer_Details
FROM superstore_sales;
select customer_name,length(customer_name) from superstore_sales;
select * from superstore_sales where sales> ( select avg(sales) from superstore_sales );
SELECT
    Product_Name,
    SUM(Sales) AS Total_Sales
FROM superstore_sales
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 5;
SELECT
    Customer_Name,
    SUM(Sales) AS Total_Sales
FROM superstore_sales
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 5;
SELECT Region, SUM(Sales) AS Total_Sales
FROM superstore_sales
GROUP BY Region
ORDER BY Total_Sales DESC;
SELECT Region, SUM(Sales) AS Total_Sales
FROM superstore_sales;