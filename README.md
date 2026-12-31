# Retail Sales Analysis | SQL Project

An end-to-end retail sales analysis project using MySQL and a star schema to uncover customer behavior, product performance, sales trends, and business insights through advanced SQL queries.

## Project Overview

This project analyzes retail sales data to identify revenue patterns, evaluate customer value, measure product performance, and generate actionable business insights.

The database follows a star schema design, with one fact table connected to four dimension tables.

## Dataset Overview

| Table | Records |
|---|---:|
| Fact Sales | 43,900 |
| Customers | 2,000 |
| Products | 400 |
| Stores | 20 |

The dataset covers sales activity across 2024 and 2025.

## Tools & Technologies

- MySQL
- SQL
- MySQL Workbench
- GitHub

## SQL Concepts Used

- Database and table analysis
- INNER JOIN and LEFT JOIN
- Aggregate functions
- GROUP BY and HAVING
- Subqueries
- Common Table Expressions (CTEs)
- CASE statements
- Window functions
- Ranking functions
- NTILE()
- LAG()
- Month-over-Month (MoM) analysis
- Year-over-Year (YoY) analysis
- Rolling averages
- Business performance scoring

## Business Analysis

The project contains nine SQL scripts covering different areas of retail business analysis.

Key analytical areas include:

- Overall sales and revenue analysis
- Customer purchasing behavior
- Customer revenue contribution
- Customer segmentation
- Product performance
- Store performance
- Category analysis
- Discount effectiveness
- Monthly and yearly sales trends
- Advanced business performance analysis

## Advanced Business Analysis

The advanced analysis includes:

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

## Key Findings

- The top 20% of customers contribute approximately 65.18% of total revenue.
- Customer revenue contribution is highly concentrated among a smaller group of customers.
- Product performance varies significantly across the product portfolio.
- Higher discount groups show lower observed profit margins.
- Monthly and yearly revenue analysis reveals changing sales patterns.
- Store performance scoring helps compare locations using revenue, gross profit, and profit margin.

## Business Recommendations

- Prioritize customer retention strategies for high-value customers.
- Investigate underperforming products and evaluate their profitability.
- Review discount strategies to balance sales growth and profitability.
- Monitor monthly and yearly revenue trends.
- Use store performance metrics to identify opportunities for operational improvement.

## Project Structure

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
│   └── SQL query results
│
└── README.md
