USE retail_sales_analysis;


-- =====================================================
-- 01. CHECK FOR NULL VALUES
-- =====================================================

SELECT
    SUM(sale_id IS NULL) AS null_sale_id,
    SUM(customer_key IS NULL) AS null_customer_key,
    SUM(store_key IS NULL) AS null_store_key,
    SUM(product_key IS NULL) AS null_product_key,
    SUM(date_key IS NULL) AS null_date_key,
    SUM(time_of_day IS NULL) AS null_time_of_day,
    SUM(category IS NULL) AS null_category,
    SUM(quantity IS NULL) AS null_quantity,
    SUM(discount_pct IS NULL) AS null_discount_pct,
    SUM(revenue IS NULL) AS null_revenue,
    SUM(unit_price IS NULL) AS null_unit_price
FROM fact_sales;


-- =====================================================
-- 02. CHECK FOR DUPLICATE SALE IDs
-- =====================================================

SELECT
    sale_id,
    COUNT(*) AS duplicate_count
FROM fact_sales
GROUP BY sale_id
HAVING COUNT(*) > 1;


-- =====================================================
-- 03. CHECK INVALID QUANTITIES
-- =====================================================

SELECT *
FROM fact_sales
WHERE quantity <= 0;


-- =====================================================
-- 04. CHECK INVALID UNIT PRICES
-- =====================================================

SELECT *
FROM fact_sales
WHERE unit_price <= 0;


-- =====================================================
-- 05. CHECK DISCOUNT VALUES
-- =====================================================

-- Display all distinct discount percentages.

SELECT DISTINCT
    discount_pct
FROM fact_sales
ORDER BY discount_pct;


-- Find discounts outside the valid 0–1 range.

SELECT *
FROM fact_sales
WHERE discount_pct < 0
   OR discount_pct > 1;


-- =====================================================
-- 06. CHECK NEGATIVE OR ZERO REVENUE
-- =====================================================

SELECT *
FROM fact_sales
WHERE revenue <= 0;


-- =====================================================
-- 07. INVESTIGATE REVENUE CALCULATION DIFFERENCES
-- =====================================================

-- Compare stored revenue against the expected
-- revenue using quantity, unit price and discount.

SELECT
    COUNT(*) AS discrepancy_count,
    ROUND(MIN(ABS(
        revenue - ROUND(
            quantity * unit_price * (1 - discount_pct), 2
        )
    )), 4) AS minimum_difference,
    ROUND(MAX(ABS(
        revenue - ROUND(
            quantity * unit_price * (1 - discount_pct), 2
        )
    )), 4) AS maximum_difference,
    ROUND(AVG(ABS(
        revenue - ROUND(
            quantity * unit_price * (1 - discount_pct), 2
        )
    )), 6) AS average_difference
FROM fact_sales
WHERE ABS(
    revenue - ROUND(
        quantity * unit_price * (1 - discount_pct), 2
    )
) > 0.005;


-- =====================================================
-- 08. CHECK MISSING CUSTOMER REFERENCES
-- =====================================================

SELECT
    COUNT(*) AS missing_customer_references
FROM fact_sales f
LEFT JOIN dim_customer c
    ON f.customer_key = c.customer_key
WHERE c.customer_key IS NULL;


-- =====================================================
-- 09. CHECK MISSING PRODUCT REFERENCES
-- =====================================================

SELECT
    COUNT(*) AS missing_product_references
FROM fact_sales f
LEFT JOIN dim_product p
    ON f.product_key = p.product_key
WHERE p.product_key IS NULL;


-- =====================================================
-- 10. CHECK MISSING STORE REFERENCES
-- =====================================================

SELECT
    COUNT(*) AS missing_store_references
FROM fact_sales f
LEFT JOIN dim_store s
    ON f.store_key = s.store_key
WHERE s.store_key IS NULL;


-- =====================================================
-- 11. CHECK MISSING DATE REFERENCES
-- =====================================================

SELECT
    COUNT(*) AS missing_date_references
FROM fact_sales f
LEFT JOIN dim_date d
    ON f.date_key = d.date_key
WHERE d.date_key IS NULL;