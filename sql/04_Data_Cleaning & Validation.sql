--Project: Messy sales SQL ANALYsis
--Stage: DATA CLEANING
--PURPOSE: Correct confirmed data-quality issues
--Target table: Sales
--Backup table: Sales_Original

--CLEANING Task 1 : Standardize City Names

UPDATE Sales 
SET City='Mumbai'
WHERE lower(trim(City))='mumbai'; 

UPDATE Sales 
SET City='Pune'
WHERE lower(trim(City))='pune'; 

UPDATE Sales 
SET City='Thane'
WHERE lower(trim(City))='thane'; 

--CLEANING Task 2 : Handle Missing Customer_Name

UPDATE Sales
SET Customer_Name='Non_Customer'
WHERE Customer_Name is NULL
or trim(Customer_Name)='';

--CLEANING Task 3: Remove Invalid -ve Quantity

DELETE FROM Sales WHERE Quantity<0;

-- 4. Remove exact duplicate rows

DELETE FROM Sales
WHERE ROWID not in(
     SELECT min(ROWID)
	 FROM Sales
	 GROUP by
	 Order_ID,
    Order_Date,
    Customer_Name,
    City,
    Category,
    Quantity,
    Sales,
    Profit
    );

-- 5.Convert YYYY/MM/DD to DD-MM-YYYY

UPDATE Sales
SET Order_Date =
    SUBSTR(Order_Date, 9, 2) || '-' ||
    SUBSTR(Order_Date, 6, 2) || '-' ||
    SUBSTR(Order_Date, 1, 4)
WHERE Order_Date GLOB
    '[0-9][0-9][0-9][0-9]/[0-9][0-9]/[0-9][0-9]'; 
	
-- 6. DATA QUALITY CORRECTION
--    During validation, total Sales in SQL did not match Excel.
--    Investigation found that Sales for ORD-1014 was stored as TEXT.
--    Because the value contained a comma(1,900).
    --Fix comma-formated Sales value stored as TEXT.
	--Remove the comma and convert the value to INTEGER.	
	 UPDATE Sales 
  SET Sales = CAST(replace(Sales,',','')AS INTEGER)
  WHERE Order_ID='ORD-1014'; 
	
	
--------------------------------------DATA VALIDATION-------------------------------------------------

--CHECK 1: Missing or blank VALUES

SELECT count(*)AS missing_customer_names
FROM Sales
WHERE Customer_Name is NULL
or trim(Customer_Name)='';

--CHECK 2: Duplicate Order_IDs

SELECT Order_ID,count(*)AS occurences
FROM Sales
GROUP by Order_ID
HAVING count(*)>1;

--CHECK 3: Negative Quantities

SELECT *
FROM Sales
WHERE Quantity<0;

--CHECK 4: Remaining slash-format dates

SELECT Order_ID,Order_Date
FROM Sales
WHERE Order_Date like '%/%';

--CHECK 5: Inconsistent City Capitalization

SELECT DISTINCT City
FROM Sales
ORDER by City;

--CHECK 6:  Confirm Date formats dd-mm-yyyy
 select Order_Date from Sales;

--CHECK 7:  FINAL DATA VALIDATION

--Check total records,missing Sales values,
--minimum Sales, and maximum Sales.
SELECT 
count(*)AS total_rows,
count(Sales)AS Sales_Value_present,
min(Sales)As Minimum_sales,
max(Sales)As Maximum_sales 
FROM Sales;
