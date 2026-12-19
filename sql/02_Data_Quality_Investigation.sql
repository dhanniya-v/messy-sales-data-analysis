--Data Quality Investigation
-- Check city names and how often they appear
SELECT
    City,
    COUNT(*) AS record_count
FROM Sales
GROUP BY City
ORDER BY City;

-- Check city names that has EXTRA SPACE
SELECT DISTINCT
    City,
    '['||City||']'AS city_with_boundaries
FROM Sales
ORDER BY City;
