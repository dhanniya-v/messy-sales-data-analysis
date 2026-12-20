##### Python Sales Data Analysis



1. ###### Project Overview

This project focuses on analysing a messy sales dataset using Python and Pandas.

The project follows a complete data analysis workflow, starting with data inspection and quality investigation, followed by data cleaning, validation, and business analysis.

2. ###### Project Objectives
* Inspect the original sales dataset.
* Identify data quality issues.
* Clean and transform the dataset.
* Validate the cleaned data.
* Analyse sales and profit performance.
* Identify meaningful business insights.
3. ###### Dataset Description

The original dataset contains 41 rows and 8 columns.

The dataset includes the following columns:

Column Name| Description
Category| Product category
City| City where the order was placed
Customer\_Name| Customer name
Order\_Date| Date of the order
Order\_ID| Unique order identifier
Profit| Profit earned from the order
Quantity| Number of items ordered
Sales| Sales amount

4. ###### Tools and Technologies
* Python
* Pandas
* Jupyter Notebook
5. ###### Project Workflow

The project is organised into five Jupyter Notebooks.

1. Sales Data Inspection
* Loaded the original dataset.
* Checked the first and last rows.
* Examined the dataset shape, columns, and data types.
* Reviewed descriptive statistics.
2. Sales Data Quality Investigation
* Identified missing values.
* Checked for duplicate records.
* Investigated inconsistent city and category values.
* Identified negative quantity values.
* Examined date and sales data formats.
3. Sales Data Cleaning
* Handled missing customer names.
* Removed duplicate records.
* Removed records with negative quantities.
* Standardised city and category names.
* Converted sales values into numeric format.
* Corrected and converted order dates into datetime format.
4. Sales Data Validation
* Checked the cleaned dataset dimensions.
* Verified missing values and duplicate records.
* Checked quantity values.
* Verified date and numeric data types.
* Reviewed the cleaned data to ensure consistency.
5. Sales Business Analysis
* Analysed sales by city.
* Analysed profit by city.
* Analysed sales by category.
* Analysed profit by category.
* Analysed sales by month.
* Calculated the total number of unique orders.
6. ###### Key Business Insights
* Mumbai generated the highest sales and profit among the cities.
* Furniture was the top-performing category in terms of sales and profit.
* September recorded the highest monthly sales.
* The cleaned dataset contained 39 unique orders.
7. ###### Project Files

The project contains the following files:

* "data/" – Original and cleaned sales datasets.
* "notebooks/" – Five Jupyter Notebooks covering the analysis workflow.
* "Python \_README" – Project documentation.
* "Python \_Results \_Summary" – Summary of the analysis results.
8. ###### Conclusion

The analysis identified differences in sales and profit performance across cities and product categories.

Key findings showed that Mumbai generated the highest sales and profit, Furniture was the top-performing category, and September recorded the highest monthly sales.

The project demonstrates an end-to-end data analysis workflow using Python and Pandas, from raw data inspection and cleaning to validation and business insight generation.

