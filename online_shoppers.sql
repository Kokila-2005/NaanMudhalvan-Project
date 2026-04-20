CREATE DATABASE shoppers;
show databases;
use shoppers;
show tables;
SELECT * FROM online_shoppers;

-- Average Product Related Duration by Month --
SELECT Month,
       AVG(ProductRelated_Duration) AS avg_product_duration
FROM online_shoppers
GROUP BY Month;

-- Maximum & Minimum Bounce Rate by Month --
SELECT Month,
       MAX(BounceRates) AS max_bounce,
       MIN(BounceRates) AS min_bounce
FROM online_shoppers
GROUP BY Month;

-- Top 5 Sessions with Highest Page Value --
SELECT *
FROM online_shoppers
ORDER BY PageValues DESC
LIMIT 5;

-- Total Product Related Duration --
SELECT 
   SUM(ProductRelated_Duration) AS total_product_time
FROM online_shoppers;

-- Sessions with High Bounce Rate (> 0.1) --
SELECT *
FROM online_shoppers
WHERE BounceRates > 0.1;

-- Average Exit Rate per Visitor Type --
SELECT VisitorType,
       AVG(ExitRates) AS avg_exit_rate
FROM online_shoppers
GROUP BY VisitorType;

-- Total Sessions per Month --
SELECT Month,
       COUNT(*) AS total_sessions
FROM online_shoppers
GROUP BY Month;

-- Months with High Average Page Value (> 5) --
SELECT Month,
       ROUND(AVG(PageValues),2) AS avg_page_value
FROM online_shoppers
GROUP BY Month
HAVING AVG(PageValues) > 5;

-- Revenue Count by Visitor Type --
SELECT VisitorType,
       COUNT(*) AS total_purchases
FROM online_shoppers
WHERE Revenue = 'TRUE'
GROUP BY VisitorType;

-- Average Bounce Rate by Browser (Performance Check) --
SELECT Browser,
       ROUND(AVG(BounceRates),3) AS avg_bounce_rate
FROM online_shoppers
GROUP BY Browser;