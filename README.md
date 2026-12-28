# Sales-and-Profitability-Analysis
# 📊 Sales and Profitability Analysis

## 📌 Project Overview

Sales and Profitability Analysis is an end-to-end data analytics project focused on analyzing business sales performance, profitability, product performance, and regional sales trends.

The project uses a dataset containing 5,008 sales records across multiple business dimensions, including customers, products, categories, regions, discounts, sales, costs, and profits.

The primary objective is to identify business trends, understand factors affecting profitability, evaluate product performance, and generate actionable insights using Python, SQL, Excel, and Power BI.

## 🎯 Business Objectives

- Analyze overall sales and profit performance.
- Identify the most profitable and least profitable products.
- Evaluate sales and profitability across product categories.
- Analyze regional and city-wise business performance.
- Understand the impact of discounts on profitability.
- Compare customer segment performance.
- Identify monthly and yearly sales trends.
- Build an interactive Power BI dashboard.
- Generate business recommendations based on data.

## 📂 Dataset Information

**Dataset:** `sales_profitability_analysis_dataset.csv`

- Total Records: 5,008
- Total Columns: 20
- Time Period: 2023–2025
- Data Format: CSV

### Dataset Columns

| Column | Description |
|---|---|
| Order_ID | Unique order identifier |
| Order_Date | Date when the order was placed |
| Customer_ID | Customer identifier |
| Customer_Name | Customer name |
| Segment | Customer segment |
| Region | Sales region |
| State | State of the customer |
| City | City of the customer |
| Category | Product category |
| Sub_Category | Product subcategory |
| Product | Product name |
| Quantity | Number of units sold |
| Unit_Price | Price per unit |
| Discount | Discount applied |
| Sales | Total sales amount |
| Cost | Total product cost |
| Profit | Profit generated |
| Payment_Method | Customer payment method |
| Ship_Mode | Shipping method |
| Ship_Date | Order shipping date |

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning, manipulation, and exploratory analysis |
| Pandas | Data processing and manipulation |
| NumPy | Numerical calculations |
| Matplotlib | Data visualization |
| Excel | Initial data inspection and analysis |
| MySQL | Business queries and data analysis |
| Power BI | Interactive dashboard development |
| DAX | Calculated measures and business KPIs |

## 🔄 Project Workflow

### 1. Data Understanding

- Imported the sales dataset.
- Examined the dataset structure.
- Identified column names and data types.
- Checked the number of records and columns.
- Understood the business dimensions and measures.

### 2. Data Cleaning (Python & Excel)

Performed data preparation to improve data quality.

Key activities:

- Checked missing values.
- Identified duplicate records.
- Corrected data types.
- Converted date columns into appropriate formats.
- Checked numerical columns for inconsistencies.
- Prepared the cleaned dataset for further analysis.

### 3. Exploratory Data Analysis (Python)

Used Pandas, NumPy, and Matplotlib to explore the dataset.

Analysis included:

- Total sales and profit analysis.
- Monthly and yearly sales trends.
- Product-wise sales and profitability.
- Category and subcategory analysis.
- Region-wise performance.
- Customer segment analysis.
- Discount and profit relationships.
- Quantity and order analysis.

### 4. SQL Analysis (MySQL)

Imported the cleaned dataset into MySQL using the table name:

`Sales_Data`

Performed SQL analysis to answer important business questions.

Key SQL concepts used:

- SELECT
- WHERE
- GROUP BY
- ORDER BY
- HAVING
- CASE WHEN
- COUNT()
- SUM()
- AVG()
- Aggregate functions
- Data filtering and grouping

### 5. Power BI Dashboard Development

Developed an interactive Power BI dashboard to monitor sales and profitability.

Created a Calendar table and established a relationship with the Order_Date column for time-based analysis.

Developed three dashboard pages:

**Page 1: Sales Overview**

- Total Sales
- Total Profit
- Total Orders
- Total Quantity
- Monthly Sales Trends
- Category-wise Sales
- Region-wise Sales
- Segment-wise Sales
- City-wise Sales

**Page 2: Profitability Analysis**

- Total Profit
- Profit Margin
- Profit by Category
- Profit by Product
- Discount Analysis
- Product Profitability
- Sales vs Profit Analysis

**Page 3: Regional & Product Analysis**

- Regional Sales Performance
- City-wise Sales Distribution
- Product Performance
- Category and Subcategory Analysis
- Payment Method Analysis
- Shipping Mode Analysis
- Geographic Sales Distribution

### 6. Dashboard Interactivity

Implemented slicers to allow users to explore business performance dynamically.

Slicers included:

- Year
- Region
- Category
- Segment

## 📈 Key Business Findings

The following product-level profit values were obtained from SQL analysis:

| Product | Total Profit |
|---|---:|
| Sticky Notes | ₹262,923.53 |
| Calculator | ₹286,749.29 |
| Marker Set | ₹302,473.38 |

These results demonstrate how SQL aggregation can be used to evaluate individual product profitability.

The broader analysis also focused on:

- Identifying high-performing products.
- Understanding regional sales distribution.
- Evaluating category-level profitability.
- Investigating the relationship between discounts and profit.
- Comparing customer segment performance.

## 📊 Power BI Dashboard

The interactive dashboard provides a consolidated view of business performance.

It allows users to analyze sales, profit, product performance, and regional trends through interactive charts, KPI cards, and slicers.

## 💡 Business Recommendations

Based on the analytical framework, the following business recommendations can be explored:

1. Focus on products generating higher profits to improve overall profitability.
2. Investigate products with high sales but low profit margins.
3. Evaluate discount strategies to avoid unnecessary reductions in profit.
4. Identify high-performing regions and understand their sales drivers.
5. Monitor monthly sales trends to support business planning.
6. Analyze customer segments to improve targeted marketing strategies.
7. Review product costs and pricing strategies to improve profit margins.

## 📁 Project Structure

```text
Sales-and-Profitability-Analysis/
│
├── Dataset/
│   ├── sales_profitability_analysis_dataset.csv
│   └── cleaned_sales_data.csv
│
├── Python/
│   └── Sales_EDA.ipynb
│
├── SQL/
│   └── Sales_Analysis.sql
│
├── Excel/
│   └── Initial_Analysis.xlsx
│
├── PowerBI/
│   └── Sales_Dashboard.pbix
│
├── Screenshots/
│   ├── Sales_Overview.png
│   ├── Profitability_Analysis.png
│   └── Regional_Product_Analysis.png
│
├── Documentation/
│   └── Business_Insights.pdf
│
└── README.md
```

## 🚀 Skills Demonstrated

- Data Cleaning and Preprocessing
- Exploratory Data Analysis (EDA)
- Python Programming
- SQL Querying
- Data Aggregation
- Business Intelligence
- Data Visualization
- Power BI Dashboard Development
- DAX Measures
- Sales Performance Analysis
- Profitability Analysis
- Business Problem Solving
- Analytical Thinking

## 👨‍💻 Author

## Jay Parmar

Aspiring Data Analyst

Technical Skills: Python | SQL | Excel | Power BI | Pandas | NumPy | Matplotlib

- LinkedIn: https://www.linkedin.com/in/jay-parmar-87bb57292/

