--Project: Messy sales SQL ANALYsis
--Stage: BUSINESS ANALYSIS
--PURPOSE: Analyse Cleaned Sales Data
--Target table: Sales
--Backup table: Sales_Original


--Analysis 1 : Overall Business Performance
SELECT 
   sum(Sales)As Total_sales,
   sum(Profit)As Total_profit,
   sum(Quantity)As Total_quantity,
   count( DISTINCT Order_ID)As Total_orders
   FROM Sales;
   
--Analysis 2 :Sales & Profit by City

   --Analysis 2A :Sales by City (which City has MAX Sales)
   SELECT 
     City,sum(Sales)as Total_sales
	  FROM Sales
	  GROUP by City
	  ORDER by Total_sales DESC;
	  
   --Analysis 2B :Profit by City (which City has MAX Profit)
   SELECT 
     City,sum(Profit)as Total_profit
	  FROM Sales
	  GROUP by City
	  ORDER by Total_profit DESC;

	   --Analysis 2C :ORDER by City (which City has Most & Fewest Orders)
   SELECT 
     City,count(DISTINCT Order_ID)as Total_orders
	  FROM Sales
	  GROUP by City
	  ORDER by Total_orders DESC;


--Analysis 3 :Sales & Profit by Category

   --Analysis 3A :Sales by Category (which Category has MAX Sales)
   SELECT 
     Category,sum(Sales)as Total_sales
	  FROM Sales
	  GROUP by Category
	  ORDER by Total_sales DESC;
	  
   --Analysis 3B :Profit by Category (which Category has MAX Profit)
   SELECT 
     Category,sum(Profit)as Total_profit
	  FROM Sales
	  GROUP by Category
	  ORDER by Total_profit DESC;

	   --Analysis 3C :ORDER by Category (which Category has Most & Fewest Orders)
   SELECT 
     Category,count(DISTINCT Order_ID)as Total_orders
	  FROM Sales
	  GROUP by Category
	  ORDER by Total_orders DESC;
	  
	  
	   --Analysis 3D:Quantity by Category (which Category has Most & Fewest Quantity)
   SELECT 
     Category,sum(Quantity)as Total_quantity
	  FROM Sales
	  GROUP by Category
	  ORDER by Total_quantity DESC;
	  
--Analysis 4 :Monthly Sales & Profit & ORDER

SELECT
        substr(Order_Date,7,4)||'-'||
		substr(Order_Date,4,2)AS sales_month,
		sum(Sales)AS Total_Sales,
		sum(Profit)AS Total_Profit,
		count(DISTINCT Order_ID)AS Total_Orders
FROM Sales
GROUP by sales_month
ORDER by sales_month; 		
   

   
	 
