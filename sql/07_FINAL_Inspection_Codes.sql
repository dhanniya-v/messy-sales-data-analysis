      --ANALYSIS  

--Maximum Sales & Minimum Sales for comparing with Excel VALUES.

-- To find why  EXCEL & SQL analysis showing different values for Total_Sales???

SELECT 
   sum(Sales)As Total_sales,
   count(Sales)As Sales_values_present,
   min(Sales)As Minimum_sales,
   max(Sales)As Maximum_sales
   FROM Sales;

   --INSPECTION 
   
  -- Check data type of Sales.
   --Because got problem when compare with max(sales)value in EXCEL ANALYSIS.

   SELECT 
      Order_ID,
	  Sales,
	  typeof(Sales)As sales_data_type
	FROM Sales 
    ORDER BY Sales DESC
    LIMIT 20;
  
/*  SOLUTION
    Fix comma-formated Sales value stored as TEXT.
	This caused the SQL Sales summary to differ from EXCEL.
	Remove the comma and convert the value to INTEGER.
    
	found that ONLY max(Sales) WITH Order_ID='ORD-1014' datatype is TEXT .
    All other Sales VALUES datatype are INTEGER.
	So UPDATE the specific max(Sales)datatype to INTEGER . */
  
  UPDATE Sales 
  SET Sales = CAST(replace(Sales,',','')AS INTEGER)
  WHERE Order_ID='ORD-1014'; 
  
  
  
  
