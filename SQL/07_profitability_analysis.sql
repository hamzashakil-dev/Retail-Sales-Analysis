-- =====================================================
-- 08 PROFITABILITY ANALYSIS
-- Project: Retail Sales Analysis
-- Database: MySQL
-- =====================================================

USE retail_sales_analysis;


-- =====================================================
-- QUERY 01: Inspect Product Dimension
-- Business Question:
-- What product cost and pricing information is available?
-- =====================================================

SELECT *
FROM dim_product;


-- =====================================================
-- QUERY 02: Overall Company Profitability
-- Business Question:
-- How profitable is the company overall?
-- =====================================================

SELECT
    ROUND(SUM(fs.revenue), 2) AS total_revenue,

    ROUND(SUM(
        dp.unit_cost * fs.quantity
    ), 2) AS total_cost,

    ROUND(SUM(
        fs.revenue - dp.unit_cost * fs.quantity
    ), 2) AS gross_profit,

    ROUND(
        SUM(fs.revenue - dp.unit_cost * fs.quantity)
        / NULLIF(SUM(fs.revenue), 0) * 100, 2
    ) AS profit_margin_pct

FROM fact_sales fs
JOIN dim_product dp
    ON fs.product_key = dp.product_key;


-- =====================================================
-- QUERY 03: Gross Profit by Product
-- Business Question:
-- Which products generate the highest gross profit?
-- =====================================================

SELECT
    dp.product_key,
    dp.product_name,
    dp.category,

    ROUND(SUM(fs.revenue), 2) AS total_revenue,

    ROUND(SUM(
        dp.unit_cost * fs.quantity
    ), 2) AS total_cost,

    ROUND(SUM(
        fs.revenue - dp.unit_cost * fs.quantity
    ), 2) AS gross_profit

FROM fact_sales fs
JOIN dim_product dp
    ON fs.product_key = dp.product_key

GROUP BY
    dp.product_key,
    dp.product_name,
    dp.category

ORDER BY gross_profit DESC;


-- =====================================================
-- QUERY 04: Gross Profit by Category
-- Business Question:
-- Which product categories generate the most profit?
-- =====================================================

SELECT
    dp.category,

    ROUND(SUM(fs.revenue), 2) AS total_revenue,

    ROUND(SUM(
        dp.unit_cost * fs.quantity
    ), 2) AS total_cost,

    ROUND(SUM(
        fs.revenue - dp.unit_cost * fs.quantity
    ), 2) AS gross_profit

FROM fact_sales fs
JOIN dim_product dp
    ON fs.product_key = dp.product_key

GROUP BY dp.category
ORDER BY gross_profit DESC;


-- =====================================================
-- QUERY 05: Profit Margin by Category
-- Business Question:
-- Which categories have the highest profit margins?
-- =====================================================

SELECT
    dp.category,

    ROUND(SUM(fs.revenue), 2) AS total_revenue,

    ROUND(SUM(
        fs.revenue - dp.unit_cost * fs.quantity
    ), 2) AS gross_profit,

    ROUND(
        SUM(fs.revenue - dp.unit_cost * fs.quantity)
        / NULLIF(SUM(fs.revenue), 0) * 100, 2
    ) AS profit_margin_pct

FROM fact_sales fs
JOIN dim_product dp
    ON fs.product_key = dp.product_key

GROUP BY dp.category
ORDER BY profit_margin_pct DESC;


-- =====================================================
-- QUERY 06: Gross Profit by Store
-- Business Question:
-- Which stores generate the highest gross profit?
-- =====================================================

SELECT
    ds.store_name,
    ds.city,
    ds.region,

    ROUND(SUM(fs.revenue), 2) AS total_revenue,

    ROUND(SUM(
        dp.unit_cost * fs.quantity
    ), 2) AS total_cost,

    ROUND(SUM(
        fs.revenue - dp.unit_cost * fs.quantity
    ), 2) AS gross_profit,

    ROUND(
        SUM(fs.revenue - dp.unit_cost * fs.quantity)
        / NULLIF(SUM(fs.revenue), 0) * 100, 2
    ) AS profit_margin_pct

FROM fact_sales fs
JOIN dim_product dp
    ON fs.product_key = dp.product_key
JOIN dim_store ds
    ON fs.store_key = ds.store_key

GROUP BY
    ds.store_key,
    ds.store_name,
    ds.city,
    ds.region

ORDER BY gross_profit DESC;


-- =====================================================
-- QUERY 07: Gross Profit by Region
-- Business Question:
-- Which regions are the most profitable?
-- =====================================================

SELECT
    ds.region,

    COUNT(DISTINCT fs.store_key) AS total_stores,

    ROUND(SUM(fs.revenue), 2) AS total_revenue,

    ROUND(SUM(
        dp.unit_cost * fs.quantity
    ), 2) AS total_cost,

    ROUND(SUM(
        fs.revenue - dp.unit_cost * fs.quantity
    ), 2) AS gross_profit,

    ROUND(
        SUM(fs.revenue - dp.unit_cost * fs.quantity)
        / NULLIF(SUM(fs.revenue), 0) * 100, 2
    ) AS profit_margin_pct

FROM fact_sales fs
JOIN dim_product dp
    ON fs.product_key = dp.product_key
JOIN dim_store ds
    ON fs.store_key = ds.store_key

GROUP BY ds.region
ORDER BY gross_profit DESC;


-- =====================================================
-- QUERY 08: Gross Profit by Customer
-- Business Question:
-- Which customers generate the highest gross profit?
-- =====================================================

SELECT
    fs.customer_key,

    COUNT(DISTINCT fs.sale_id) AS total_sales_records,

    SUM(fs.revenue) AS total_revenue,

    ROUND(SUM(
        dp.unit_cost * fs.quantity
    ), 2) AS total_cost,

    ROUND(SUM(
        fs.revenue - dp.unit_cost * fs.quantity
    ), 2) AS gross_profit,

    ROUND(
        SUM(fs.revenue - dp.unit_cost * fs.quantity)
        / NULLIF(SUM(fs.revenue), 0) * 100, 2
    ) AS profit_margin_pct

FROM fact_sales fs
JOIN dim_product dp
    ON fs.product_key = dp.product_key

GROUP BY fs.customer_key
ORDER BY gross_profit DESC;


-- =====================================================
-- QUERY 09: Discount Impact on Profitability
-- Business Question:
-- Do discounts reduce profit margins?
-- =====================================================

SELECT
    CASE
        WHEN fs.discount_pct = 0 THEN 'No Discount'
        WHEN fs.discount_pct <= 0.10 THEN 'Low Discount'
        WHEN fs.discount_pct <= 0.20 THEN 'Medium Discount'
        ELSE 'High Discount'
    END AS discount_group,

    COUNT(DISTINCT fs.sale_id) AS total_sales_records,

    ROUND(SUM(fs.revenue), 2) AS total_revenue,

    ROUND(SUM(
        fs.revenue - dp.unit_cost * fs.quantity
    ), 2) AS gross_profit,

    ROUND(
        SUM(fs.revenue - dp.unit_cost * fs.quantity)
        / NULLIF(SUM(fs.revenue), 0) * 100, 2
    ) AS profit_margin_pct

FROM fact_sales fs
JOIN dim_product dp
    ON fs.product_key = dp.product_key

GROUP BY discount_group
ORDER BY profit_margin_pct DESC;


-- =====================================================
-- QUERY 10: Product Profitability Ranking
-- Business Question:
-- Which products rank highest in gross profit and margin?
-- Concepts: CTEs and Window Functions
-- =====================================================

WITH product_profitability AS (
    SELECT
        dp.product_key,
        dp.product_name,
        dp.category,

        SUM(fs.revenue) AS total_revenue,

        SUM(
            fs.revenue - dp.unit_cost * fs.quantity
        ) AS gross_profit,

        SUM(
            fs.revenue - dp.unit_cost * fs.quantity
        ) / NULLIF(SUM(fs.revenue), 0) * 100
            AS profit_margin_pct

    FROM fact_sales fs
    JOIN dim_product dp
        ON fs.product_key = dp.product_key

    GROUP BY
        dp.product_key,
        dp.product_name,
        dp.category
)

SELECT
    product_key,
    product_name,
    category,

    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(gross_profit, 2) AS gross_profit,
    ROUND(profit_margin_pct, 2) AS profit_margin_pct,

    DENSE_RANK() OVER (
        ORDER BY gross_profit DESC
    ) AS profit_rank,

    DENSE_RANK() OVER (
        ORDER BY profit_margin_pct DESC
    ) AS margin_rank

FROM product_profitability
ORDER BY profit_rank;