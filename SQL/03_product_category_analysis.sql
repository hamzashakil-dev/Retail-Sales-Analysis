-- ============================================
-- 01. TOP 10 PRODUCTS BY REVENUE
-- ============================================

SELECT
    p.product_key,
    p.product_name,
    p.category,
    ROUND(SUM(f.revenue), 2) AS total_revenue
FROM fact_sales AS f
INNER JOIN dim_product AS p
    ON f.product_key = p.product_key
GROUP BY
    p.product_key,
    p.product_name,
    p.category
ORDER BY total_revenue DESC
LIMIT 10;


-- ============================================
-- 02. TOP 10 PRODUCTS BY QUANTITY SOLD
-- ============================================

SELECT
    p.product_key,
    p.product_name,
    p.category,
    SUM(f.quantity) AS total_quantity_sold
FROM fact_sales AS f
INNER JOIN dim_product AS p
    ON f.product_key = p.product_key
GROUP BY
    p.product_key,
    p.product_name,
    p.category
ORDER BY total_quantity_sold DESC
LIMIT 10;


-- ============================================
-- 03. BOTTOM 10 PRODUCTS BY QUANTITY SOLD
-- ============================================

SELECT
    p.product_key,
    p.product_name,
    p.category,
    SUM(f.quantity) AS total_quantity_sold
FROM fact_sales AS f
INNER JOIN dim_product AS p
    ON f.product_key = p.product_key
GROUP BY
    p.product_key,
    p.product_name,
    p.category
ORDER BY total_quantity_sold ASC
LIMIT 10;


-- ============================================
-- 04. BOTTOM 10 PRODUCTS BY REVENUE
-- ============================================

SELECT
    p.product_key,
    p.product_name,
    p.category,
    ROUND(SUM(f.revenue), 2) AS total_revenue
FROM fact_sales AS f
INNER JOIN dim_product AS p
    ON f.product_key = p.product_key
GROUP BY
    p.product_key,
    p.product_name,
    p.category
ORDER BY total_revenue ASC
LIMIT 10;


-- ============================================
-- 05. CATEGORY PERFORMANCE ANALYSIS
-- ============================================

SELECT
    p.category,
    ROUND(SUM(f.revenue), 2) AS total_revenue,
    SUM(f.quantity) AS total_quantity_sold,
    COUNT(*) AS total_sales_records
FROM fact_sales AS f
INNER JOIN dim_product AS p
    ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY total_revenue DESC;


-- ============================================
-- 06. CATEGORY REVENUE CONTRIBUTION
-- ============================================

SELECT
    p.category,
    ROUND(SUM(f.revenue), 2) AS total_revenue,
    ROUND(
        SUM(f.revenue) * 100 /
        (SELECT SUM(revenue) FROM fact_sales),
        2
    ) AS revenue_percentage
FROM fact_sales AS f
INNER JOIN dim_product AS p
    ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY revenue_percentage DESC;


-- ============================================
-- 07. AVERAGE REVENUE PER UNIT BY CATEGORY
-- ============================================

SELECT
    p.category,
    ROUND(SUM(f.revenue), 2) AS total_revenue,
    ROUND(
        SUM(f.revenue) / SUM(f.quantity),
        2
    ) AS average_revenue_per_unit
FROM fact_sales AS f
INNER JOIN dim_product AS p
    ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY average_revenue_per_unit DESC;