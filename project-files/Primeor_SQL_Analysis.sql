USE Primeor_Ecommerce;

-- 1. TOP 10 MOST PROFITABLE PRODUCTS
SELECT TOP 10
    product_name,
    SUM(profit) AS total_profit
FROM dbo.e_commerce_orders
WHERE profit IS NOT NULL
GROUP BY product_name
ORDER BY total_profit DESC;

-- 2. TOP 10 CUSTOMERS BY SALES
SELECT TOP 10
    customer_name,
    SUM(sales) AS total_sales
FROM dbo.e_commerce_orders
GROUP BY customer_name
ORDER BY total_sales DESC;

-- 3. REGION-WISE TOTAL SALES
SELECT
    region,
    SUM(sales) AS total_sales
FROM dbo.e_commerce_orders
GROUP BY region
ORDER BY total_sales DESC;

-- 4. CATEGORY-WISE AVERAGE PROFIT
SELECT
    category,
    AVG(profit) AS average_profit
FROM dbo.e_commerce_orders
WHERE profit IS NOT NULL
GROUP BY category
ORDER BY average_profit DESC;

-- 5. CATEGORY WITH THE HIGHEST DISCOUNT
SELECT TOP 1
    category,
    AVG(discount) AS average_discount
FROM dbo.e_commerce_orders
GROUP BY category
ORDER BY average_discount DESC;

-- 6. ORDERS WITH NEGATIVE PROFIT
SELECT
    order_id,
    order_date,
    customer_name,
    product_name,
    sales,
    profit
FROM dbo.e_commerce_orders
WHERE profit < 0
ORDER BY profit ASC;

-- 7. MONTHLY SALES TREND
SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    SUM(sales) AS total_sales
FROM dbo.e_commerce_orders
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
    sales_year,
    sales_month;

-- 8. MARKET-WISE REVENUE ANALYSIS
SELECT
    market,
    SUM(sales) AS total_revenue
FROM dbo.e_commerce_orders
GROUP BY market
ORDER BY total_revenue DESC;

-- 9. TOP-PERFORMING SUB-CATEGORIES
SELECT TOP 10
    sub_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM dbo.e_commerce_orders
GROUP BY sub_category
ORDER BY total_sales DESC;

-- 10. SHIPPING MODE USAGE ANALYSIS
SELECT
    ship_mode,
    COUNT(*) AS number_of_records,
    COUNT(DISTINCT order_id) AS distinct_orders
FROM dbo.e_commerce_orders
GROUP BY ship_mode
ORDER BY number_of_records DESC;

