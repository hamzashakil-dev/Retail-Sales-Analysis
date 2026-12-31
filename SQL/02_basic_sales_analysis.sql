USE retail_sales_analysis;

-- ============================================
-- 01. TOTAL REVENUE
-- ============================================

SELECT
    ROUND(SUM(revenue), 2) AS total_revenue
FROM fact_sales;


-- ============================================
-- 02. TOTAL QUANTITY SOLD
-- ============================================

SELECT
    SUM(quantity) AS total_quantity_sold
FROM fact_sales;


-- ============================================
-- 03. TOTAL SALES RECORDS
-- ============================================

SELECT
    COUNT(*) AS total_sales_records
FROM fact_sales;


-- ============================================
-- 04. AVERAGE REVENUE PER SALES RECORD
-- ============================================

SELECT
    ROUND(AVG(revenue), 2) AS average_revenue
FROM fact_sales;


-- ============================================
-- 05. HIGHEST AND LOWEST REVENUE
-- ============================================

SELECT
    ROUND(MAX(revenue), 2) AS highest_revenue,
    ROUND(MIN(revenue), 2) AS lowest_revenue
FROM fact_sales;


-- ============================================
-- 06. TOTAL DISCOUNT AMOUNT
-- ============================================

SELECT
    ROUND(
        SUM(quantity * unit_price * discount_pct),
        2
    ) AS total_discount_amount
FROM fact_sales;


-- ============================================
-- 07. AVERAGE DISCOUNT PERCENTAGE
-- ============================================

SELECT
    ROUND(AVG(discount_pct) * 100, 2)
        AS average_discount_percentage
FROM fact_sales;
