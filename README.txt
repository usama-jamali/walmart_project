Walmart Data Cleaning, Analysis, and Database Integration Project

📌 Project Overview

This project focuses on cleaning raw Walmart sales data, performing
exploratory data analysis (EDA), and integrating the cleaned dataset
into a MySQL database for advanced querying. The analysis provides
insights into customer behavior, sales performance, and branch-level
comparisons.

------------------------------------------------------------------------

⚙️ Steps Performed

1. Importing Libraries & Loading Data

-   Imported essential Python libraries (pandas, numpy, matplotlib,
    seaborn, mysql.connector, os, warnings).
-   Loaded the raw dataset (walmart.csv) into a pandas DataFrame.

Why: To prepare the environment and read the dataset for cleaning and
analysis.

------------------------------------------------------------------------

2. Data Cleaning

-   Checked dataset info and structure using df.info().
-   Converted the date column to datetime format.
-   Identified and filled missing values using median for numeric
    columns.
-   Cleaned the unit_price column by removing the $ symbol and
    converting it to float.
-   Removed duplicate rows using df.drop_duplicates().
-   Generated descriptive statistics with df.describe().
-   Created a new feature total_price = quantity * unit_price.

Why: Data cleaning ensures accuracy, consistency, and readiness for
storage and analysis.

------------------------------------------------------------------------

3. Exporting Clean Data

-   Saved the cleaned dataset into a CSV file: cleaned_data.csv.

Why: To preserve the cleaned version for future use and database
insertion.

------------------------------------------------------------------------

4. Database Integration (Python → MySQL)

-   Connected to MySQL using mysql.connector.
-   Created a function to map pandas datatypes to SQL datatypes.
-   Automatically generated CREATE TABLE statements based on the CSV
    schema.
-   Inserted cleaned data row by row into the MySQL database
    (walmart_cln table).
-   Handled NaN values as SQL NULL.

Why: To make the dataset structured, queryable, and persistent in a
relational database.

------------------------------------------------------------------------

5. SQL Analysis (Walmartprjct.sql)

Several queries were executed on the cleaned dataset stored in MySQL:

1.  Most Frequently Used Payment Method
2.  Number of Branches in Each City
3.  Highest-Rated Category in Each Branch
4.  Busiest Day for Each Branch
5.  Total Quantity Sold per Payment Method
6.  Average, Minimum, and Maximum Ratings by City and Category
7.  Total Profit per Category
8.  Most Common Payment Method per Branch
9.  Sales Categorized into Morning, Afternoon, Evening Shifts
10. Top 5 Branches with Highest Revenue Decrease (Year-over-Year)

Why: These queries uncover customer trends, branch performance,
profitability, and time-based sales behavior.

------------------------------------------------------------------------

🗂️ Project Files

-   walmart.ipynb → Python notebook with data cleaning, EDA, and MySQL
    integration.
-   Walmartprjct.sql → SQL file with analytical queries on cleaned data.
-   cleaned_data.csv → Exported cleaned dataset.
-   README.txt → Documentation of project steps and insights.

------------------------------------------------------------------------

🚀 How to Run

1.  Clone the repository or download project files.

2.  Install required Python libraries:

        pip install pandas numpy matplotlib seaborn mysql-connector-python

3.  Import the dataset (walmart.csv) into Python.

4.  Run walmart.ipynb to clean and export data.

5.  Load cleaned_data.csv into MySQL using the provided Python script.

6.  Run SQL queries from Walmartprjct.sql in MySQL Workbench or any SQL
    client.

------------------------------------------------------------------------

📊 Results & Insights

-   Identified top-performing categories and busiest branches.
-   Determined revenue drop trends across years.
-   Discovered sales behavior across time shifts.
-   Analyzed payment methods and customer preferences.

------------------------------------------------------------------------

✅ Conclusion

This project demonstrates a complete ETL pipeline:
- Extract: Loaded Walmart dataset.
- Transform: Cleaned and engineered features.
- Load: Inserted data into MySQL for analysis.
- Analyze: Generated insights using SQL queries.
