USE retail_sales_analysis;

-- ============================================
-- TIME-BASED SALES ANALYSIS
-- Project: Retail Sales Analysis
-- Database: MySQL
-- Period: 2024–2025
-- ============================================


-- 01. MONTHLY REVENUE TRENDS
-- Question: How much revenue did the business
-- generate each month?

SELECT
    d.year,
    d.month,
    d.month_name,
    ROUND(SUM(f.revenue), 2) AS monthly_revenue
FROM fact_sales f
JOIN dim_date d ON f.date_key = d.date_key
GROUP BY d.year, d.month, d.month_name
ORDER BY d.year, d.month;


-- 02. MONTHLY SALES VOLUME
-- Question: How many units and sales records
-- did the business generate each month?

SELECT
    d.year,
    d.month,
    d.month_name,
    SUM(f.quantity) AS total_units_sold,
    COUNT(*) AS total_sales_records
FROM fact_sales f
JOIN dim_date d ON f.date_key = d.date_key
GROUP BY d.year, d.month, d.month_name
ORDER BY d.year, d.month;


-- 03. MONTHLY YEAR-OVER-YEAR GROWTH
-- Question: How much did monthly revenue grow
-- compared with the same month last year?
-- LAG with 12 rows assumes all months are present.

WITH monthly_sales AS (
    SELECT
        d.year,
        d.month,
        d.month_name,
        SUM(f.revenue) AS monthly_revenue
    FROM fact_sales f
    JOIN dim_date d ON f.date_key = d.date_key
    GROUP BY d.year, d.month, d.month_name
),
previous_year AS (
    SELECT
        year,
        month,
        month_name,
        monthly_revenue,
        LAG(monthly_revenue, 12) OVER (
            ORDER BY year, month
        ) AS previous_year_revenue
    FROM monthly_sales
)
SELECT
    year,
    month,
    month_name,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    ROUND(previous_year_revenue, 2)
        AS previous_year_revenue,
    ROUND(
        (monthly_revenue - previous_year_revenue)
        / NULLIF(previous_year_revenue, 0) * 100, 2
    ) AS yoy_growth_pct
FROM previous_year
ORDER BY year, month;


-- 04. TOP 5 MONTHS BY REVENUE
-- Question: Which five months generated
-- the highest revenue?

SELECT
    d.year,
    d.month_name,
    ROUND(SUM(f.revenue), 2) AS monthly_revenue
FROM fact_sales f
JOIN dim_date d ON f.date_key = d.date_key
GROUP BY d.year, d.month, d.month_name
ORDER BY monthly_revenue DESC
LIMIT 5;


-- 05. BOTTOM 5 MONTHS BY REVENUE
-- Question: Which five months generated
-- the lowest revenue?

SELECT
    d.year,
    d.month_name,
    ROUND(SUM(f.revenue), 2) AS monthly_revenue
FROM fact_sales f
JOIN dim_date d ON f.date_key = d.date_key
GROUP BY d.year, d.month, d.month_name
ORDER BY monthly_revenue ASC
LIMIT 5;


-- 06. WEEKDAY VS WEEKEND PERFORMANCE
-- Question: How do weekday and weekend
-- sales metrics compare?

SELECT
    d.is_weekend,
    ROUND(SUM(f.revenue), 2) AS total_revenue,
    SUM(f.quantity) AS total_units_sold,
    COUNT(*) AS total_sales_records,
    ROUND(AVG(f.revenue), 2) AS average_revenue_per_record
FROM fact_sales f
JOIN dim_date d ON f.date_key = d.date_key
GROUP BY d.is_weekend
ORDER BY total_revenue DESC;


-- 07. DAY-OF-WEEK SALES ANALYSIS
-- Question: Which day of the week generates
-- the highest revenue and sales volume?

SELECT
    d.day_of_week,
    d.day_name,
    ROUND(SUM(f.revenue), 2) AS total_revenue,
    SUM(f.quantity) AS total_units_sold,
    COUNT(*) AS total_sales_records,
    ROUND(AVG(f.revenue), 2) AS average_revenue
FROM fact_sales f
JOIN dim_date d ON f.date_key = d.date_key
GROUP BY d.day_of_week, d.day_name
ORDER BY d.day_of_week;


-- 08. QUARTERLY SALES ANALYSIS
-- Question: Which quarters generate the
-- highest revenue and sales volume?

SELECT
    d.year,
    d.quarter,
    ROUND(SUM(f.revenue), 2) AS total_revenue,
    SUM(f.quantity) AS total_units_sold,
    COUNT(*) AS total_sales_records,
    ROUND(AVG(f.revenue), 2) AS average_revenue
FROM fact_sales f
JOIN dim_date d ON f.date_key = d.date_key
GROUP BY d.year, d.quarter
ORDER BY d.year, d.quarter;


-- 09. QUARTERLY YEAR-OVER-YEAR GROWTH
-- Question: How much did quarterly revenue
-- grow compared with the same quarter last year?

WITH quarterly_sales AS (
    SELECT
        d.year,
        d.quarter,
        SUM(f.revenue) AS total_revenue
    FROM fact_sales f
    JOIN dim_date d ON f.date_key = d.date_key
    GROUP BY d.year, d.quarter
),
previous_year AS (
    SELECT
        year,
        quarter,
        total_revenue,
        LAG(total_revenue, 4) OVER (
            ORDER BY year, quarter
        ) AS previous_year_revenue
    FROM quarterly_sales
)
SELECT
    year,
    quarter,
    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(previous_year_revenue, 2)
        AS previous_year_revenue,
    ROUND(
        (total_revenue - previous_year_revenue)
        / NULLIF(previous_year_revenue, 0) * 100, 2
    ) AS yoy_growth_pct
FROM previous_year
ORDER BY year, quarter;


-- 10. HOLIDAY VS NON-HOLIDAY SALES
-- Question: How do sales metrics differ
-- between holidays and non-holidays?

SELECT
    d.is_holiday,
    ROUND(SUM(f.revenue), 2) AS total_revenue,
    SUM(f.quantity) AS total_units_sold,
    COUNT(*) AS total_sales_records,
    ROUND(AVG(f.revenue), 2) AS average_revenue_per_record
FROM fact_sales f
JOIN dim_date d ON f.date_key = d.date_key
GROUP BY d.is_holiday
ORDER BY total_revenue DESC;


-- 11. AVERAGE DAILY REVENUE BY HOLIDAY STATUS
-- Question: Do holidays generate more revenue
-- per day than non-holidays?
-- LEFT JOIN includes dates without sales.

WITH daily_sales AS (
    SELECT
        d.date_key,
        d.is_holiday,
        COALESCE(SUM(f.revenue), 0) AS daily_revenue
    FROM dim_date d
    LEFT JOIN fact_sales f ON d.date_key = f.date_key
    GROUP BY d.date_key, d.is_holiday
)
SELECT
    is_holiday,
    COUNT(*) AS total_days,
    ROUND(SUM(daily_revenue), 2) AS total_revenue,
    ROUND(AVG(daily_revenue), 2) AS average_daily_revenue
FROM daily_sales
GROUP BY is_holiday;


-- 12. AVERAGE DAILY REVENUE BY WEEKEND STATUS
-- Question: Do weekends generate more revenue
-- per day than weekdays?

WITH daily_sales AS (
    SELECT
        d.date_key,
        d.is_weekend,
        COALESCE(SUM(f.revenue), 0) AS daily_revenue
    FROM dim_date d
    LEFT JOIN fact_sales f ON d.date_key = f.date_key
    GROUP BY d.date_key, d.is_weekend
)
SELECT
    is_weekend,
    COUNT(*) AS total_days,
    ROUND(SUM(daily_revenue), 2) AS total_revenue,
    ROUND(AVG(daily_revenue), 2) AS average_daily_revenue
FROM daily_sales
GROUP BY is_weekend;


-- 13. SEASONAL SALES ANALYSIS
-- Question: Which calendar months generate
-- the most combined revenue across both years?

SELECT
    d.month,
    d.month_name,
    ROUND(SUM(f.revenue), 2) AS total_revenue,
    SUM(f.quantity) AS total_units_sold,
    COUNT(*) AS total_sales_records,
    ROUND(
        SUM(f.revenue) / COUNT(DISTINCT d.year), 2
    ) AS average_monthly_revenue
FROM fact_sales f
JOIN dim_date d ON f.date_key = d.date_key
GROUP BY d.month, d.month_name
ORDER BY total_revenue DESC;


-- 14. ANNUAL SALES PERFORMANCE
-- Question: How does overall business
-- performance compare between 2024 and 2025?

SELECT
    d.year,
    ROUND(SUM(f.revenue), 2) AS total_revenue,
    SUM(f.quantity) AS total_units_sold,
    COUNT(*) AS total_sales_records,
    ROUND(AVG(f.revenue), 2) AS average_revenue
FROM fact_sales f
JOIN dim_date d ON f.date_key = d.date_key
GROUP BY d.year
ORDER BY d.year;


-- 15. MONTHLY REVENUE RANKING
-- Question: How does each month rank against
-- other months within the same year?

WITH monthly_sales AS (
    SELECT
        d.year,
        d.month,
        d.month_name,
        SUM(f.revenue) AS monthly_revenue
    FROM fact_sales f
    JOIN dim_date d ON f.date_key = d.date_key
    GROUP BY d.year, d.month, d.month_name
)
SELECT
    year,
    month_name,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    RANK() OVER (
        PARTITION BY year
        ORDER BY monthly_revenue DESC
    ) AS revenue_rank
FROM monthly_sales
ORDER BY year, revenue_rank;


-- 16. MONTH-OVER-MONTH REVENUE GROWTH
-- Question: How much did revenue increase
-- or decrease compared with the previous month?

WITH monthly_sales AS (
    SELECT
        d.year,
        d.month,
        d.month_name,
        SUM(f.revenue) AS monthly_revenue
    FROM fact_sales f
    JOIN dim_date d ON f.date_key = d.date_key
    GROUP BY d.year, d.month, d.month_name
),
previous_month AS (
    SELECT
        year,
        month,
        month_name,
        monthly_revenue,
        LAG(monthly_revenue) OVER (
            ORDER BY year, month
        ) AS previous_month_revenue
    FROM monthly_sales
)
SELECT
    year,
    month_name,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    ROUND(previous_month_revenue, 2)
        AS previous_month_revenue,
    ROUND(
        (monthly_revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100, 2
    ) AS mom_growth_pct
FROM previous_month
ORDER BY year, month;


-- 17. ANNUAL YEAR-OVER-YEAR REVENUE GROWTH
-- Question: How much did annual revenue grow
-- compared with the previous year?

WITH annual_sales AS (
    SELECT
        d.year,
        SUM(f.revenue) AS total_revenue
    FROM fact_sales f
    JOIN dim_date d ON f.date_key = d.date_key
    GROUP BY d.year
),
previous_year AS (
    SELECT
        year,
        total_revenue,
        LAG(total_revenue) OVER (
            ORDER BY year
        ) AS previous_year_revenue
    FROM annual_sales
)
SELECT
    year,
    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(previous_year_revenue, 2)
        AS previous_year_revenue,
    ROUND(
        (total_revenue - previous_year_revenue)
        / NULLIF(previous_year_revenue, 0) * 100, 2
    ) AS yoy_growth_pct
FROM previous_year
ORDER BY year;


-- 18. CUMULATIVE MONTHLY REVENUE
-- Question: How does revenue accumulate
-- throughout each year?
-- The running total resets every January.

WITH monthly_sales AS (
    SELECT
        d.year,
        d.month,
        d.month_name,
        SUM(f.revenue) AS monthly_revenue
    FROM fact_sales f
    JOIN dim_date d ON f.date_key = d.date_key
    GROUP BY d.year, d.month, d.month_name
)
SELECT
    year,
    month_name,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    ROUND(
        SUM(monthly_revenue) OVER (
            PARTITION BY year
            ORDER BY month
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ), 2
    ) AS cumulative_revenue
FROM monthly_sales
ORDER BY year, month;


-- 19. ROLLING 3-MONTH AVERAGE REVENUE
-- Question: What is the underlying revenue
-- trend after smoothing monthly fluctuations?

WITH monthly_sales AS (
    SELECT
        d.year,
        d.month,
        d.month_name,
        SUM(f.revenue) AS monthly_revenue
    FROM fact_sales f
    JOIN dim_date d ON f.date_key = d.date_key
    GROUP BY d.year, d.month, d.month_name
)
SELECT
    year,
    month_name,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    ROUND(
        AVG(monthly_revenue) OVER (
            ORDER BY year, month
            ROWS BETWEEN 2 PRECEDING
            AND CURRENT ROW
        ), 2
    ) AS rolling_3_month_avg
FROM monthly_sales
ORDER BY year, month;


-- 20. MONTHLY REVENUE CONTRIBUTION
-- Question: What percentage of annual revenue
-- does each month contribute?

WITH monthly_sales AS (
    SELECT
        d.year,
        d.month,
        d.month_name,
        SUM(f.revenue) AS monthly_revenue
    FROM fact_sales f
    JOIN dim_date d ON f.date_key = d.date_key
    GROUP BY d.year, d.month, d.month_name
)
SELECT
    year,
    month_name,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    ROUND(
        monthly_revenue * 100.0 /
        NULLIF(
            SUM(monthly_revenue) OVER (
                PARTITION BY year
            ), 0
        ), 2
    ) AS annual_contribution_pct
FROM monthly_sales
ORDER BY year, month;