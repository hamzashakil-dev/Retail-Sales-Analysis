# Retail Sales Analysis | SQL Project

An end-to-end retail sales analysis project using MySQL and advanced SQL techniques to investigate customer behavior, product performance, store profitability, discount effectiveness, and sales trends.

## 1. Project Overview

The objective of this project is to analyze retail sales data and transform raw sales records into meaningful business insights.

The project uses a **star schema data model** and a collection of SQL scripts to examine different aspects of retail business performance.

The analysis focuses on answering important business questions, identifying performance patterns, evaluating profitability, and developing data-driven business recommendations.

## 2. Business Objectives

- Analyze overall revenue, costs, and profitability.
- Identify high-value customers and understand revenue concentration.
- Evaluate product and category performance.
- Compare sales performance across store locations.
- Investigate the relationship between discounts and profitability.
- Analyze monthly and yearly revenue trends.
- Identify business opportunities through advanced analytical techniques.
- Develop actionable recommendations based on the findings.

## 3. Dataset Overview

The database contains one fact table and four dimension tables.

| Table | Records | Description |
|---|---:|---|
| `fact_sales` | 43,900 | Retail sales records |
| `dim_customer` | 2,000 | Customer information |
| `dim_product` | 400 | Product information |
| `dim_store` | 20 | Store information |
| `dim_date` | 2024–2025 | Date dimension |

**Dataset period:** January 2024 – December 2025.

### Data Model

The project follows a star schema structure.

- **Fact table:** `fact_sales`
- **Dimension tables:**
  - `dim_customer`
  - `dim_product`
  - `dim_store`
  - `dim_date`

The fact table connects to the dimension tables through their respective keys, enabling analysis across customers, products, stores, and dates.

## 4. Tools and Technologies

- **MySQL:** Database management and SQL analysis.
- **MySQL Workbench:** Query execution and database exploration.
- **SQL:** Data analysis, transformation, aggregation, and business intelligence.
- **GitHub:** Project documentation and version control.

## 5. SQL Concepts and Techniques

The project applies a range of SQL techniques, including:

- SELECT, WHERE, ORDER BY
- Aggregate functions
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Multiple-table joins
- Subqueries
- Common Table Expressions (CTEs)
- CASE statements
- Conditional aggregation
- Window functions
- Ranking functions
- `ROW_NUMBER()`
- `RANK()`
- `DENSE_RANK()`
- `NTILE()`
- `LAG()`
- Running totals
- Rolling averages
- Month-over-Month (MoM) analysis
- Year-over-Year (YoY) analysis
- Percentage calculations
- Business performance scoring

## 6. Business Analysis

The project consists of eight SQL scripts covering different areas of retail sales analysis.

The analysis explores:

- Overall sales and revenue performance.
- Customer purchasing behavior.
- Customer revenue contribution.
- Customer segmentation.
- Product performance and profitability.
- Store-level performance.
- Product category analysis.
- Discount effectiveness.
- Monthly and yearly revenue trends.
- Advanced business performance evaluation.

## 7. Advanced Business Analysis

The final analysis script contains ten advanced business queries.

| Query | Analysis | Business Purpose |
|---|---|---|
| 01 | Customer Revenue Concentration | Identify how revenue is distributed among customers. |
| 02 | Pareto Customer Analysis | Examine customer revenue contribution through quintile segmentation. |
| 03 | Customer Value Segmentation | Classify customers according to revenue contribution. |
| 04 | Month-over-Month Revenue Growth | Measure monthly revenue changes. |
| 05 | Year-over-Year Revenue Growth | Compare revenue against the same month in the previous year. |
| 06 | Three-Month Rolling Revenue Average | Smooth monthly revenue fluctuations. |
| 07 | Product Performance Classification | Categorize products according to performance. |
| 08 | Discount Effectiveness Analysis | Evaluate revenue and profitability across discount groups. |
| 09 | Revenue and Profitability Trends | Examine changes in revenue and profitability. |
| 10 | Strategic Business Performance Scorecard | Compare store performance using weighted business metrics. |

## 8. Key Findings

The analysis revealed several important business patterns:

- The top 20% of customers contribute approximately 65.18% of total revenue.
- Customer revenue contribution is concentrated among a relatively small group of customers.
- Product performance varies significantly across the product portfolio.
- Higher discount groups show lower observed profit margins.
- Monthly and yearly revenue analysis reveals changing sales patterns.
- Store performance scoring helps compare locations using revenue, gross profit, and profit margin.

## 9. Business Recommendations

Based on the analytical findings, the following recommendations can be considered:

### Customer Management
- Prioritize customer retention strategies for high-value customers.
- Develop targeted campaigns to increase customer engagement.
- Investigate opportunities to improve revenue contribution from lower-value customer segments.

### Product Management
- Monitor underperforming products and investigate their profitability.
- Identify high-performing products for inventory and marketing prioritization.
- Evaluate product-level revenue and profit contribution before making assortment decisions.

### Discount Strategy
- Review discount strategies to balance revenue growth and profitability.
- Investigate whether higher discounts generate sufficient additional sales to justify reduced margins.
- Monitor profitability across different discount levels.

### Store Performance
- Investigate the operational factors behind differences in store performance.
- Identify practices used by high-performing locations.
- Use revenue, gross profit, and profit margin together when evaluating stores.

### Revenue Monitoring
- Monitor monthly and yearly revenue trends.
- Investigate unusual revenue fluctuations.
- Use rolling averages to understand underlying performance trends.

## 10. Project Structure

```text
retail-sales-analysis/
│
├── SQL/
│   └── SQL analysis scripts
│
├── Dataset/
│   └── Dataset CSV files
│
├── Screenshots/
│   └── Selected query results
│
└── README.md
