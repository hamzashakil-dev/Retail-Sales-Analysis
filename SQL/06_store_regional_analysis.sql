-- =====================================================
-- STORE & REGIONAL ANALYSIS
-- Project: Retail Sales Analysis
-- Database: retail_sales_analysis
-- =====================================================

USE retail_sales_analysis;

-- =====================================================
-- QUERY 01: INSPECT STORE DIMENSION
-- =====================================================

-- Business Question:
-- What store information is available for analysis?

DESCRIBE dim_store;

-- Business Purpose:
-- Understand the store dimension structure before
-- joining it with the sales fact table.


-- =====================================================
-- QUERY 02: REVENUE BY STORE
-- =====================================================

-- Business Question:
-- Which stores generate the most and least revenue?

SELECT
    ds.store_key,
    ds.store_name,
    ds.city,
    ds.region,
    ROUND(SUM(fs.revenue), 2) AS total_revenue
FROM fact_sales fs
JOIN dim_store ds
    ON fs.store_key = ds.store_key
GROUP BY
    ds.store_key,
    ds.store_name,
    ds.city,
    ds.region
ORDER BY total_revenue DESC;

-- Business Purpose:
-- Identify the highest and lowest revenue-generating
-- stores and compare their geographic performance.


-- =====================================================
-- QUERY 03: UNITS SOLD BY STORE
-- =====================================================

-- Business Question:
-- Which stores sell the highest and lowest
-- quantities of products?

SELECT
    ds.store_name,
    ds.city,
    ds.region,
    SUM(fs.quantity) AS total_units_sold
FROM fact_sales fs
JOIN dim_store ds
    ON fs.store_key = ds.store_key
GROUP BY
    ds.store_key,
    ds.store_name,
    ds.city,
    ds.region
ORDER BY total_units_sold DESC;

-- Business Purpose:
-- Compare store-level sales volume and identify
-- high-demand and low-demand store locations.


-- =====================================================
-- QUERY 04: AVERAGE REVENUE PER UNIT BY STORE
-- =====================================================

-- Business Question:
-- How much revenue does each store generate
-- per unit sold?

SELECT
    ds.store_name,
    SUM(fs.quantity) AS total_units_sold,
    ROUND(SUM(fs.revenue), 2) AS total_revenue,
    ROUND(
        SUM(fs.revenue) /
        NULLIF(SUM(fs.quantity), 0),
        2
    ) AS avg_revenue_per_unit
FROM fact_sales fs
JOIN dim_store ds
    ON fs.store_key = ds.store_key
GROUP BY
    ds.store_key,
    ds.store_name
ORDER BY avg_revenue_per_unit DESC;

-- Business Purpose:
-- Compare revenue per unit across stores.
-- Differences may reflect product mix, prices
-- or discounts.


-- =====================================================
-- QUERY 05: REVENUE BY REGION
-- =====================================================

-- Business Question:
-- Which regions generate the most and least revenue?

SELECT
    ds.region,
    COUNT(DISTINCT ds.store_key) AS total_stores,
    ROUND(SUM(fs.revenue), 2) AS total_revenue
FROM fact_sales fs
JOIN dim_store ds
    ON fs.store_key = ds.store_key
GROUP BY ds.region
ORDER BY total_revenue DESC;

-- Business Purpose:
-- Compare regional revenue and the number of
-- revenue-generating stores in each region.


-- =====================================================
-- QUERY 06: REGIONAL REVENUE CONTRIBUTION
-- =====================================================

-- Business Question:
-- What percentage of total company revenue
-- does each region generate?

SELECT
    ds.region,
    ROUND(SUM(fs.revenue), 2) AS total_revenue,
    ROUND(
        SUM(fs.revenue) * 100.0 /
        NULLIF(
            (SELECT SUM(revenue) FROM fact_sales),
            0
        ),
        2
    ) AS revenue_contribution_pct
FROM fact_sales fs
JOIN dim_store ds
    ON fs.store_key = ds.store_key
GROUP BY ds.region
ORDER BY revenue_contribution_pct DESC;

-- Business Purpose:
-- Understand each region's contribution to
-- overall company revenue.


-- =====================================================
-- QUERY 07: PERFORMANCE BY STORE TYPE
-- =====================================================

-- Business Question:
-- Which store types generate the most revenue
-- and sell the most units?

SELECT
    ds.store_type,
    COUNT(DISTINCT ds.store_key) AS total_stores,
    SUM(fs.quantity) AS total_units_sold,
    ROUND(SUM(fs.revenue), 2) AS total_revenue,
    ROUND(
        SUM(fs.revenue) /
        COUNT(DISTINCT ds.store_key),
        2
    ) AS avg_revenue_per_store
FROM fact_sales fs
JOIN dim_store ds
    ON fs.store_key = ds.store_key
GROUP BY ds.store_type
ORDER BY total_revenue DESC;

-- Business Purpose:
-- Compare store types by revenue, sales volume
-- and average revenue per store.


-- =====================================================
-- QUERY 08: STORE PERFORMANCE RANKING
-- =====================================================

-- Business Question:
-- How does each store rank according to
-- total revenue?

WITH store_revenue AS (
    SELECT
        ds.store_key,
        ds.store_name,
        ds.region,
        ds.store_type,
        SUM(fs.revenue) AS total_revenue
    FROM fact_sales fs
    JOIN dim_store ds
        ON fs.store_key = ds.store_key
    GROUP BY
        ds.store_key,
        ds.store_name,
        ds.region,
        ds.store_type
)

SELECT
    store_name,
    region,
    store_type,
    ROUND(total_revenue, 2) AS total_revenue,
    RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS revenue_rank
FROM store_revenue
ORDER BY revenue_rank;

-- Business Purpose:
-- Rank stores according to revenue and identify
-- the highest and lowest performing locations.


-- =====================================================
-- QUERY 09: UNDERPERFORMING STORES
-- =====================================================

-- Business Question:
-- Which stores generate less revenue than the
-- average revenue across all stores?

WITH store_revenue AS (
    SELECT
        ds.store_key,
        ds.store_name,
        ds.region,
        ds.store_type,
        SUM(fs.revenue) AS total_revenue
    FROM fact_sales fs
    JOIN dim_store ds
        ON fs.store_key = ds.store_key
    GROUP BY
        ds.store_key,
        ds.store_name,
        ds.region,
        ds.store_type
)

SELECT
    store_name,
    region,
    store_type,
    ROUND(total_revenue, 2) AS total_revenue
FROM store_revenue
WHERE total_revenue < (
    SELECT AVG(total_revenue)
    FROM store_revenue
)
ORDER BY total_revenue ASC;

-- Business Purpose:
-- Identify stores performing below the company-wide
-- average revenue per store.
-- Below-average revenue does not necessarily
-- indicate low profitability.


-- =====================================================
-- QUERY 10: YEAR-OVER-YEAR STORE REVENUE GROWTH
-- =====================================================

-- Business Question:
-- Which stores experienced the highest and lowest
-- revenue growth between 2024 and 2025?

WITH yearly_store_sales AS (
    SELECT
        ds.store_key,
        ds.store_name,
        dd.year,
        SUM(fs.revenue) AS yearly_revenue
    FROM fact_sales fs
    JOIN dim_store ds
        ON fs.store_key = ds.store_key
    JOIN dim_date dd
        ON fs.date_key = dd.date_key
    WHERE dd.year IN (2024, 2025)
    GROUP BY
        ds.store_key,
        ds.store_name,
        dd.year
),

store_growth AS (
    SELECT
        store_key,
        store_name,
        SUM(
            CASE WHEN year = 2024
                THEN yearly_revenue ELSE 0 END
        ) AS revenue_2024,
        SUM(
            CASE WHEN year = 2025
                THEN yearly_revenue ELSE 0 END
        ) AS revenue_2025
    FROM yearly_store_sales
    GROUP BY
        store_key,
        store_name
)

SELECT
    store_name,
    ROUND(revenue_2024, 2) AS revenue_2024,
    ROUND(revenue_2025, 2) AS revenue_2025,
    ROUND(
        (revenue_2025 - revenue_2024) * 100.0 /
        NULLIF(revenue_2024, 0),
        2
    ) AS yoy_growth_pct
FROM store_growth
ORDER BY yoy_growth_pct DESC;

-- Business Purpose:
-- Identify growing and declining stores.
-- Growth is NULL when 2024 revenue is zero.


-- =====================================================
-- END OF STORE & REGIONAL ANALYSIS
-- =====================================================