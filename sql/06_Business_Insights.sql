/*
Project: Messy Sales SQL Analysis
Stage: Business Insights
Source Table: Sales
Original Backup Table: Sales_Original

Purpose:
Summarize business findings from the SQL analysis
and suggest possible actions for the business.
*/


-- INSIGHT 1: OVERALL BUSINESS PERFORMANCE

-- Overall sales, profit, quantity and distinct orders
-- were calculated using aggregate SQL functions.


-- INSIGHT 2: CITY PERFORMANCE

-- Mumbai recorded the highest sales and highest profit.
-- Nashik recorded the lowest sales and lowest profit.

-- Business Recommendation:
-- Investigate the factors contributing to Mumbai's performance.
-- Review sales opportunities and customer demand in Nashik.


-- INSIGHT 3: CATEGORY PERFORMANCE

-- Furniture recorded the highest sales and highest profit.
-- Office Supplies recorded the lowest sales and lowest profit.

-- Business Recommendation:
-- Review Furniture demand, stock availability and profitability.
-- Investigate the reasons for lower Office Supplies performance.


-- INSIGHT 4: MONTHLY PERFORMANCE

-- September recorded the highest sales.
-- October recorded the second-highest sales.

-- Business Recommendation:
-- Compare monthly sales, profit and order counts.
-- Investigate the reasons for differences between months.


-- INSIGHT 5: DATA QUALITY

-- The original dataset contained data-quality issues:
-- 1. Missing customer name
-- 2. Negative quantity
-- 3. Duplicate records
-- 4. Inconsistent city names
-- 5. Inconsistent date formats

-- Cleaning actions were applied to the Sales table.
-- Sales_Original was retained as the original backup.


-- PROJECT CONCLUSION

-- SQL was used to inspect, clean and analyze sales data.
-- Aggregate functions, GROUP BY, ORDER BY,
-- CASE, SUBSTR and other SQL techniques were used.
-- The analysis identified differences in city,
-- product category and monthly performance.
