##### SQL Results Summary



###### 1\. Project Overview



This project involved inspecting, cleaning, validating, and analysing a messy sales dataset using SQL in DB Browser for SQLite.



###### 2\. Final Data Summary



**Metric        | Final Result**

Total records | 39

Total sales   | 69,830

Total profit  | 8,695

Total quantity| 112

Total orders  | 39

Minimum sales | 450

Maximum sales | 3,500



###### 3\. Data Quality Issues Identified



\- Missing customer names

\- Duplicate records

\- Invalid negative quantity

\- Inconsistent city-name capitalisation and spacing

\- Inconsistent date formats

\- A Sales value stored as text because of comma formatting



###### 4\. Data Cleaning Performed



\- Replaced missing customer names with "Non-customer"

\- Standardised city names

\- Corrected inconsistent date formatting

\- Removed the confirmed invalid negative-quantity record

\- Removed confirmed duplicate records

\- Corrected the comma-formatted Sales value and ensured it was stored numerically

\- Validated the final dataset, which contains 39 records



###### 5\. Key Business Findings



\- City performance: Mumbai recorded the highest sales and highest profit, while Nashik recorded the lowest sales and lowest profit.

\- Category performance: Furniture recorded the highest sales and profit, while Office Supplies recorded the lowest sales and profit.

\- Monthly performance: September recorded the highest sales, followed by October.



###### 6\. Recommendations



\- Investigate the factors contributing to Mumbai's stronger sales and profitability.

\- Review the performance of Nashik and Office Supplies to identify possible improvement opportunities.

\- Investigate the reasons for the difference in monthly sales between September and October.

\- Maintain consistent data-entry rules for sales amounts, dates, city names, and quantities.



These recommendations identify areas for further investigation; the dataset alone does not establish the causes of the differences.



###### 7\. Validation



The final SQL metrics were checked against the Excel results. The total sales, total profit, total quantity, total orders, minimum sales, and maximum sales now match.

###### 

###### 8\. Conclusion



This project demonstrates SQL skills in data inspection, data-quality investigation, backup creation, cleaning, validation, aggregation, and business analysis. It also demonstrates why checking data types is important before calculating business metrics.



Tools: SQLite, DB Browser for SQLite, SQL.

