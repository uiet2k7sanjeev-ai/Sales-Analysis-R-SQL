-- Sales Analysis Queries

-- 1. Total Revenue & Profit
SELECT 
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM sales;

-- 2. Region Wise Performance
SELECT 
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM sales
GROUP BY region
ORDER BY total_sales DESC;

-- 3. Loss Making Sub-Categories
SELECT 
    sub_category,
    SUM(profit) AS total_profit
FROM sales
GROUP BY sub_category
HAVING total_profit < 0;

-- 4. Discount Impact on Profit
SELECT 
    discount,
    AVG(profit) AS avg_profit
FROM sales
GROUP BY discount
ORDER BY discount;
