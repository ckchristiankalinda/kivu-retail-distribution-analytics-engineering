# Kivu Retail Distribution | Retail Analytics & Business Intelligence

**An end-to-end Retail Analytics Engineering project using  PostgreSQL, dbt and Power BI to transform raw retail data into reliable business insights.**

---

## 1. Project Overview

Kivu Retail Distribution is a fictional retail distribution company operating across three cities in the Democratic Republic of Congo (DRC): Goma, Bukavu and Kinshasa.

The company manages multiple product categories, including food, beverages, household products and personal care items.

As the business operates across different locations and manages a variety of products, monitoring sales performance, understanding product profitability and maintaining healthy inventory levels are essential for effective decision-making.

This project focuses on building an end-to-end analytics solution that transforms operational retail data into structured analytical datasets and interactive Power BI reports.

The objective is not simply to visualize sales figures, but to provide management with a clearer understanding of business performance and the information needed to make better commercial and operational decisions.

![Executive Overview](power_bi/01_dashboard.png)

## 2. Business Problem

Retail businesses need reliable information to understand how their operations are performing. However, having sales, product, customer, store and inventory data stored separately makes it difficult to obtain a consistent view of the business.

For Kivu Retail Distribution, the analysis focuses on three main business challenges:

**1. Sales Performance**

Management needs to understand how revenue evolves over time, which stores contribute most to sales and which products generate the highest sales volumes.

**2. Product Profitability**

High sales revenue does not necessarily mean high profitability. The business needs to compare net revenue, product costs and gross profit to identify its most profitable products and categories.

**3. Inventory Management**

Insufficient stock can lead to missed sales opportunities, while poor inventory visibility makes replenishment decisions difficult. Management needs to identify out-of-stock products, low-stock items and the quantities required for replenishment.

### Business Questions

The project addresses the following questions:

- How much revenue does the business generate?
- How does sales performance evolve over time?
- Which stores contribute most to total revenue?
- Which products generate the highest sales volumes?
- Which products and categories generate the highest gross profit?
- How do product costs and discounts affect profitability?
- Which products are out of stock or below their reorder levels?
- Which stores require inventory replenishment?

## 3. Project Objectives

The main objectives are to:

- Build a structured data pipeline from raw retail data to analytical reporting.
- Clean, standardize and validate source data.
- Implement reusable data transformation models using dbt.
- Develop analytical fact and dimension tables.
- Establish a dimensional model suitable for business intelligence reporting.
- Create an interactive Power BI dashboard for sales, profitability and inventory analysis.
- Provide management with consistent metrics to support business decisions.

## 4. Data Sources & Dataset

The project uses a simulated retail dataset covering the period from January 2023 to December 2026.

The source data consists of five operational tables stored in PostgreSQL.

| Source Table | Description |
|---|---|
| `raw.sales` | Sales transactions, dates, quantities, prices, costs and discounts |
| `raw.products` | Product information, categories, brands and pricing |
| `raw.customers` | Customer information and customer types |
| `raw.stores` | Store identifiers, names and locations |
| `raw.inventory` | Product stock quantities and last restocking dates |

The dataset represents a fictional retail business and is intended for analytical and portfolio purposes.

## 5. Technology Stack

| Technology | Role in the Project |
|---|---|
| PostgreSQL | Relational database and raw data storage |
| SQL | Data transformation and business logic |
| dbt Core | Data modeling, transformation and testing |
| Power BI | Data modeling, DAX calculations and reporting |
| Git & GitHub | Version control and project documentation |

## 6. Data Architecture

The solution follows a layered analytical architecture.

```text
             SOURCE DATA
                  |
                  v
          PYTHON / PANDAS
        Data preparation
                  |
                  v
             POSTGRESQL
                  |
                  v
             RAW LAYER
       Original operational tables
                  |
                  v
            STAGING LAYER
       Standardization and cleaning
                  |
                  v
         INTERMEDIATE LAYER
      Validation and business logic
                  |
                  v
              MARTS LAYER
       Facts and dimensions
                  |
                  v
              POWER BI
       Data model, DAX and reports
                  |
                  v
        BUSINESS INSIGHTS
```

### Data Transformation Layers

**Raw Layer**

Contains the original operational tables loaded into PostgreSQL. This layer preserves the source data before analytical transformations.

**Staging Layer**

Contains one staging model for each source table:

- `stg_sales`
- `stg_products`
- `stg_customers`
- `stg_stores`
- `stg_inventory`

The staging models standardize source fields and prepare the data for downstream transformations.

**Intermediate Layer**

Contains models responsible for applying validation rules, combining related datasets and implementing business calculations.

Main models include:

- `int_sales_validated`
- `int_sales_enriched`
- `int_inventory`

**Marts Layer**

Contains the analytical models designed for reporting and business analysis.

Fact tables:

- `fct_sales`
- `fct_inventory`

Dimension tables:

- `dim_products`
- `dim_customers`
- `dim_store`

These models provide structured datasets for Power BI reporting.

## 7. Data Modeling

The analytical layer follows a dimensional modeling approach, separating measurable business events from descriptive business entities.

### Fact Tables

**fct_sales**

Stores sales-related measures and transaction information, supporting analysis of revenue, quantities sold, costs, discounts and gross profit.

**fct_inventory**

Stores inventory-related information, supporting analysis of stock quantities, inventory value, stock status and replenishment requirements.

### Dimension Tables

| Dimension | Analytical Purpose |
|---|---|
| `dim_products` | Analyze performance by product, brand and category |
| `dim_customers` | Analyze sales by customer and customer type |
| `dim_store` | Compare performance across stores and cities |
| `Dim_Date` | Support time-based analysis and aggregations |

The date dimension is created in Power BI and supports annual, quarterly and monthly reporting.

The model is designed around a star-schema approach, where dimensions filter the corresponding fact tables.

## 8. Business Metrics & Calculations

The project uses business-oriented measures to evaluate sales performance and profitability.

| Metric | Definition |
|---|---|
| Gross Sales | Quantity × Unit Price |
| Net Revenue | Gross Sales − Discount Amount |
| Total Cost | Quantity × Unit Cost |
| Gross Profit | Net Revenue − Total Cost |
| Gross Margin % | Gross Profit / Net Revenue |
| Total Units Sold | Sum of quantities sold |
| Number of Sales | Distinct count of sales transactions |
| Stock Value | Stock Quantity × Unit Cost |
| Quantity to Reorder | Quantity required to reach the reorder level |

These metrics provide a consistent foundation for comparing sales performance, evaluating profitability and monitoring inventory.

## 9. Power BI Reporting

The Power BI report is organized around four business-oriented analytical pages.

### 1. Executive Overview

Provides management with a consolidated view of business performance.

Focus areas:
- Total revenue
- Gross profit
- Gross margin
- Number of sales
- Monthly revenue trends
- Revenue by store

### 2. Sales Performance

Focuses on sales trends, product demand and store performance.

Focus areas:
- Monthly sales evolution
- Revenue by product category
- Top-selling products
- Sales by store
- Sales by payment method
- Customer segmentation

### 3. Product & Profitability Analysis

Evaluates how products and categories contribute to business profitability.

Focus areas:
- Gross profit by product
- Gross margin by category
- Revenue versus gross profit
- Product profitability ranking
- Discounts and their impact on revenue

### 4. Inventory Management

Provides an operational view of current inventory conditions.

Focus areas:
- Current stock quantities
- Inventory value
- Out-of-stock products
- Low-stock products
- Stock status by store
- Replenishment requirements

The report includes interactive filtering to support analysis by date, store, city, product and category where applicable.

## 10. Data Quality & Validation

Data quality is an important part of the analytical workflow.

The transformation process includes checks and standardization to improve the reliability of reporting datasets.

Examples include:

- Handling missing and inconsistent text values.
- Validating sales quantities and financial amounts.
- Identifying invalid discounts.
- Checking relationships between sales, products, customers and stores.
- Identifying inventory records with missing or invalid values.
- Deriving inventory status based on stock quantities and reorder levels.

The purpose of these checks is to reduce the risk of inaccurate business metrics and provide more reliable analytical outputs.

## 11. Project Structure

```text
kivu-retail-distribution-analytics/
│
├── data/
│   ├── raw/
│   └── reference/
│
├── sql/
│   └── create_raw_tables.sql
│
├── retails_analytics_dbt/
│   ├── analyses/
│   ├── macros/
│   ├── models/
│   │   ├── staging/
│   │   ├── intermediate/
│   │   └── marts/
│   ├── seeds/
│   ├── snapshots/
│   └── dbt_project.yml
│
├── power_bi/
│   ├── Kivu_Retail_Dashboard.pbix
│   └── screenshots/
│
├── docs/
│
├
│
├── .gitignore
└── README.md
```

## 12. Running the Project

The following outlines the main steps required to reproduce the analytical workflow.

**Prerequisites**

- Python
- PostgreSQL
- dbt Core with the PostgreSQL adapter
- Power BI Desktop

**Step 1 — Create the PostgreSQL database**

Create a database named `retail_analytics`.

**Step 2 — Create the raw tables**

Execute the SQL script:

```text
sql/create_raw_tables.sql
```

**Step 3 — Load the source data**

Load the corresponding CSV files into the PostgreSQL `raw` schema.

**Step 4 — Configure dbt**

Configure the PostgreSQL connection in the local dbt profile.

Do not publish database credentials or personal connection settings.

**Step 5 — Run dbt transformations**

From the dbt project directory:

```bash
dbt debug
dbt run
dbt test
```

**Step 6 — Open the Power BI report**

Open the `.pbix` file in Power BI Desktop and configure the PostgreSQL connection if necessary.

Refresh the report to retrieve the latest analytical data.

## 13. Analytical Limitations

Some aspects of the dataset should be considered when interpreting the results.

- The dataset is simulated and does not represent actual company transactions.
- Inventory data represents a current stock record rather than a historical daily inventory snapshot.
- Historical inventory movement analysis therefore requires additional snapshot data.
- The project focuses on gross profitability and does not include operating expenses, taxes or other costs required to calculate net profit.

These limitations define the scope of the current analytical solution and provide opportunities for future development.

## 14. Potential Future Improvements

Possible extensions include:

- Implementing historical inventory snapshots.
- Automating data ingestion and dbt execution.
- Implementing historical product dimension tracking with dbt snapshots and SCD Type 2 where appropriate.
- Introducing automated data quality checks in a scheduled pipeline.
- Publishing the Power BI report through Power BI Service.
- Implementing more advanced sales and inventory forecasting.

## 15. Author

**Mutia Kalinda Christian**

Data Analytics Engineer | Business Intelligence

Interested in building reliable data pipelines, analytical data models and business intelligence solutions that transform raw data into actionable insights.

- **Location:** Kampala, Uganda
- **LinkedIn:** [linkedin.com/in/mutia-kalinda-christian-b792063ba](https://linkedin.com/in/mutia-kalinda-christian-b792063ba)
- **GitHub:** [github.com/ckchristiankalinda](https://github.com/ckchristiankalinda)

---

*This project was developed as a practical portfolio project to demonstrate an end-to-end approach to retail data analytics, analytical engineering and business intelligence reporting.*
