Retail Sales Analysis | SQL Project

An end-to-end retail sales analysis project using MySQL to investigate business performance, customer behavior, product profitability, discount effectiveness, and store performance.

The project applies SQL querying and advanced analytical techniques to transform structured retail sales data into meaningful business insights and recommendations.

---

Project Overview

Retail businesses generate large volumes of transactional data. Analyzing this data helps businesses understand sales patterns, evaluate profitability, identify valuable customers, and make informed strategic decisions.

This project explores a retail sales database using SQL to answer practical business questions and uncover opportunities for improvement.

Key Objectives

- Analyze overall sales and profitability.
- Identify high-value customers and revenue concentration.
- Evaluate product and category performance.
- Examine monthly and yearly revenue growth.
- Analyze discount levels and their relationship with profitability.
- Compare store performance across regions.
- Translate analytical findings into business recommendations.

---

Dataset Overview

The dataset contains retail sales records organized using a Star Schema database design.

Dataset| Records
Fact Sales| 43,900
Customers| 2,000
Products| 400
Stores| 20
Date Dimension| Calendar dates

Analysis Period: January 2024 – December 2025

Database Tables

Fact Table

- "fact_sales"

Dimension Tables

- "dim_customer"
- "dim_product"
- "dim_store"
- "dim_date"

The fact table stores sales information and connects to the dimension tables through their respective keys.

---

Tools & Technologies

- MySQL – Database management and querying
- SQL – Data analysis and business intelligence
- MySQL Workbench – SQL development and query execution
- GitHub – Project documentation and version control

---

SQL Skills Demonstrated

- Data exploration and aggregation
- Multi-table JOINs
- GROUP BY and HAVING
- Common Table Expressions (CTEs)
- Subqueries
- CASE statements
- Aggregate functions
- Window functions
- ROW_NUMBER(), RANK(), and DENSE_RANK()
- NTILE() for customer segmentation
- LAG() for growth comparisons
- Running totals and cumulative percentages
- Rolling averages
- Month-over-Month (MoM) growth
- Year-over-Year (YoY) growth
- Weighted performance scoring

---

Business Analysis

The project includes nine SQL scripts covering different stages of retail business analysis.

1. Sales Performance Analysis

- Total revenue, cost, and gross profit
- Sales performance by category
- Regional revenue analysis
- Overall profitability

2. Customer Analysis

- Customer purchasing behavior
- Customer revenue contribution
- Customer value identification
- Revenue concentration analysis

3. Product Analysis

- Product-level revenue
- Product profitability
- Category performance
- Product contribution analysis

4. Time-Based Analysis

- Monthly revenue trends
- Yearly revenue comparisons
- Month-over-Month growth
- Year-over-Year growth

5. Store & Regional Analysis

- Store-level revenue and profitability
- Regional comparisons
- Store performance analysis

6. Advanced Business Analysis

Ten advanced analytical queries:

1. Customer Revenue Concentration
2. Customer Quintile Analysis
3. Customer Value Segmentation
4. Month-over-Month Revenue Growth
5. Year-over-Year Revenue Growth
6. Three-Month Rolling Revenue Average
7. Product Performance Classification
8. Discount Effectiveness Analysis
9. Revenue and Profitability Trends
10. Strategic Business Performance Scorecard

---

Key Business Insights

Customer Revenue Concentration

The top 20% of customers contribute approximately 65.18% of total revenue, highlighting the importance of retaining high-value customers.

Product Performance

Products are classified into four performance categories:

- Star Products
- Revenue Drivers
- Hidden Gems
- Underperformers

This classification considers both revenue and profit margin.

Discount Effectiveness

Higher discount groups demonstrate lower observed profit margins. This highlights the importance of evaluating promotional strategies alongside profitability.

Revenue Growth

The analysis examines monthly and yearly revenue changes to identify business growth patterns and fluctuations.

Store Performance

Stores are evaluated using a weighted performance score:

Metric| Weight
Revenue| 30%
Gross Profit| 40%
Profit Margin| 30%

This provides a structured approach to comparing store performance.

---

Business Recommendations

Based on the analytical findings:

- Strengthen retention strategies for high-value customers.
- Develop targeted campaigns for lower-value customer segments.
- Identify growth opportunities among high-margin products.
- Review discount policies to protect profitability.
- Monitor monthly revenue and profit trends.
- Study high-performing stores to identify practices that could be replicated.
- Investigate improvement opportunities at lower-performing stores.

---

Project Screenshots

Database Structure

"Database Structure" (Screenshots/database_structure.png)

Customer Revenue Concentration

"Customer Revenue Analysis" (Screenshots/customer_revenue.png)

Customer Segmentation

"Customer Segmentation" (Screenshots/customer_segmentation.png)

Product Performance

"Product Performance" (Screenshots/product_performance.png)

Discount Effectiveness

"Discount Analysis" (Screenshots/discount_analysis.png)

Store Performance Scorecard

"Store Performance" (Screenshots/store_scorecard.png)

---

Repository Structure

retail-sales-analysis/
│
├── SQL/
│   └── (All nine SQL scripts)
│
├── Dataset/
│   └── (Dataset CSV files)
│
├── Screenshots/
│   └── (Selected project screenshots)
│
└── README.md

---

How to Run the Project

1. Install MySQL and MySQL Workbench.
2. Import the provided retail dataset.
3. Create or select the "retail_sales_analysis" database.
4. Execute the SQL scripts in the appropriate order.
5. Review the query outputs and analytical findings.

---

Project Limitations

- The dataset is synthetic and does not represent an actual retailer.
- The dataset does not contain an order ID, so genuine average order value cannot be calculated.
- Discount analysis identifies relationships, not causal effects.
- Customer segmentation is based on revenue rather than customer lifetime value.
- Store performance rankings depend on the selected scoring weights and normalization method.

---

Future Improvements

- Develop interactive Power BI dashboards.
- Introduce RFM customer segmentation.
- Perform A/B testing for promotional strategies.
- Explore sales forecasting and demand analysis.
- Expand predictive analytics capabilities.

---

Project Status

SQL Analysis: Completed

Future development will focus on data visualization, expanded analytical techniques, and improved business reporting.

---

Developed as a practical data analytics portfolio project, demonstrating the use of SQL to investigate business problems and support data-driven decision-making.
