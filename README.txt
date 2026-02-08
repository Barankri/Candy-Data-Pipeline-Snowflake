# Candy Data Pipeline Project (Snowflake ETL)

## Project Overview
This project demonstrates a full End-to-End data pipeline built in **Snowflake** using the **Medallion Architecture** (Bronze, Silver, Gold layers). The pipeline processes candy sales data from two different regions (USA and Canada), cleanses the data, and transforms it into a Star Schema optimized for analytics.

 Architecture
The project is divided into three logical layers:
1. **Bronze Layer**: Raw data ingested from source CSV files (Sales, Customers, Products, Factories, Targets).
2. **Silver Layer**: Data cleansing, standardization of date formats, and unification of regional sales tables.
3. **Gold Layer**: Production-ready Star Schema consisting of:
   - **Fact Table**: `fact_sales` (with calculated metrics like Gross Profit and Total Cost).
   - **Dimension Tables**: `dim_customers`, `dim_products`, `dim_location`, and `dim_factories`.



 Key Challenges & Solutions
- **Data Unification**: Combined sales data from USA and Canada while handling different column structures.
- **Data Type Consistency**: Solved "Numeric value not recognized" errors by casting alphanumeric Postal Codes (e.g., Canadian 'V5K') to VARCHAR.
- **Date Standardization**: Used `TO_DATE` with explicit formatting (`MM/DD/YYYY`) to ensure consistent temporal analysis across regions.
- **Zero-Division Protection**: Implemented `NULLIF` in unit price calculations to prevent query failures.

 How to Use
1. Run `01_setup_and_bronze.sql` to initialize the database and schemas.
2. Run `02_silver_layer.sql` to process and unify the raw sales data.
3. Run `03_gold_dimensions.sql` to build the dimension tables.
4. Run `04_gold_fact_and_analytics.sql` to generate the final fact table and run the analytical report.

## Final Analytical Query
The project concludes with a "Master Join" that provides a 360-degree view of sales, including product categories, customer names, factory locations, and profitability metrics.