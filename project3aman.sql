use aman;
select * from aman;

--  1. Profit Margin Trend 
SELECT 
    DATE_FORMAT(`Order Date`, '%Y-%m') AS month,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    ROUND(SUM(Profit)/SUM(Sales)*100, 2) AS profit_margin
FROM aman
GROUP BY month
ORDER BY month;

--  2. Category Analysis 

SELECT 
    Category,
    SUM(Sales) AS sales,
    SUM(Profit) AS profit,
    ROUND(SUM(Profit)/SUM(Sales)*100, 2) AS margin
FROM aman
GROUP BY Category;


--  3. Sub-category
SELECT 
    `Sub-Category`,
    SUM(Sales) AS sales,
    SUM(Profit) AS profit
FROM aman
GROUP BY `Sub-Category`
ORDER BY profit ASC;




--  4. Region Analysis
SELECT 
    Region,
    SUM(Sales) AS sales,
    SUM(Profit) AS profit
FROM aman
GROUP BY Region;



--  5. Discount Impact
SELECT 
    Discount,
    ROUND(AVG(Profit),2) AS avg_profit
FROM aman
GROUP BY Discount
ORDER BY Discount;