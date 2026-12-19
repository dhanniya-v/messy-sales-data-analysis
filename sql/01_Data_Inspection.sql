--Data Profiling .Give all column names,etc.
PRAGMA TABLE_info(Sales);

--1.To Find Missing Values
SELECT
    COUNT(*) AS total_rows,
    SUM(CASE WHEN Order_ID IS NULL OR TRIM(Order_ID) = '' THEN 1 ELSE 0 END) AS missing_order_id,
    SUM(CASE WHEN Order_Date IS NULL OR TRIM(Order_Date) = '' THEN 1 ELSE 0 END) AS missing_order_date,
    SUM(CASE WHEN Customer_Name IS NULL OR TRIM(Customer_Name) = '' THEN 1 ELSE 0 END) AS missing_customer_name,
    SUM(CASE WHEN City IS NULL OR TRIM(City) = '' THEN 1 ELSE 0 END) AS missing_city,
    SUM(CASE WHEN Category IS NULL OR TRIM(Category) = '' THEN 1 ELSE 0 END) AS missing_category,
    SUM(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END) AS missing_quantity,
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS missing_sales,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS missing_profit
FROM Sales;


--2. Find Duplicate Order_IDs
SELECT
    Order_ID,
    COUNT(*) AS occurrences
FROM Sales
GROUP BY Order_ID
HAVING COUNT(*) > 1;

-- 3. Find negative quantities
SELECT *
FROM Sales
WHERE Quantity < 0;

-- 4. Find exact duplicate rows
SELECT
    Order_ID,
    Order_Date,
    Customer_Name,
    City,
    Category,
    Quantity,
    Sales,
    Profit,
    COUNT(*) AS occurrences
FROM Sales
GROUP BY
    Order_ID,
    Order_Date,
    Customer_Name,
    City,
    Category,
    Quantity,
    Sales,
    Profit
HAVING COUNT(*) > 1;

-- 5. Check date format consistency
    
	SELECT 
     Order_Date,
	 CASE
	    WHEN Order_Date like '%-%'
		    then 'Hyphen format'
		WHEN Order_Date like '%%'
		    then 'Slash format'
		ELSE 'other format'	
		  END as date_format
	    FROM Sales;	

-- 5A :INSPECT THE DATE FORMAT
   SELECT 
     Order_ID,Order_Date
	  FROM Sales
	  LIMIT 10;	  
	  
    --FIND THE DISTINCT DATE VALUES & HOW OFTEN EACH OCCURS
    --CHECK THE DIFFERENT DATE FORMATS
   SELECT 
     Order_Date,
	 count(*)AS record_count
	  FROM Sales
	  GROUP BY Order_Date
	  ORDER BY Order_Date;	  



