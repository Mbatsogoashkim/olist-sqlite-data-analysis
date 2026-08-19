WITH MonthlyRevenue AS (
    -- Step 1: Calculate total monthly revenue
    SELECT 
        strftime('%Y-%m', o.order_purchase_timestamp) AS year_month,
        ROUND(SUM(i.price), 2) AS current_month_revenue
    FROM orders o
    JOIN order_items i ON o.order_id = i.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY year_month
),
RevenueWithLag AS (
    -- Step 2: Use LAG() window function to pull previous month's revenue
    SELECT 
        year_month,
        current_month_revenue,
        LAG(current_month_revenue, 1) OVER (ORDER BY year_month) AS previous_month_revenue
    FROM MonthlyRevenue
)
-- Step 3: Compute percentage growth
SELECT 
    year_month,
    current_month_revenue,
    previous_month_revenue,
    ROUND(
        ((current_month_revenue - previous_month_revenue) / previous_month_revenue) * 100.0, 
        2
    ) AS mom_growth_percentage
FROM RevenueWithLag
ORDER BY year_month ASC;


WITH SellerRevenue AS (
    SELECT 
        s.seller_id,
        ROUND(SUM(i.price), 2) AS seller_total_revenue
    FROM order_items i
    JOIN orders o ON i.order_id = o.order_id
    JOIN sellers s ON i.seller_id = s.seller_id
    WHERE o.order_status = 'delivered'
    GROUP BY s.seller_id
),
RunningTotals AS (
    SELECT 
        seller_id,
        seller_total_revenue,
        SUM(seller_total_revenue) OVER (ORDER BY seller_total_revenue DESC) AS cumulative_revenue,
        SUM(seller_total_revenue) OVER () AS grand_total_revenue
    FROM SellerRevenue
)
SELECT 
    seller_id,
    seller_total_revenue,
    ROUND(cumulative_revenue, 2) AS cumulative_revenue,
    ROUND((cumulative_revenue / grand_total_revenue) * 100.0, 2) AS cumulative_percentage
FROM RunningTotals
ORDER BY seller_total_revenue DESC;


WITH OrderDeliveryStats AS (
    SELECT 
        c.customer_state,
        o.order_id,
        -- Positive value = Late delivery (Actual > Estimated)
        ROUND(JULIANDAY(o.order_delivered_customer_date) - JULIANDAY(o.order_estimated_delivery_date), 1) AS delay_in_days
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
)
SELECT 
    customer_state,
    COUNT(order_id) AS total_delivered_orders,
    SUM(CASE WHEN delay_in_days > 0 THEN 1 ELSE 0 END) AS late_orders,
    ROUND(
        (SUM(CASE WHEN delay_in_days > 0 THEN 1 ELSE 0 END) * 100.0) / COUNT(order_id), 
        2
    ) AS late_order_percentage,
    ROUND(AVG(CASE WHEN delay_in_days > 0 THEN delay_in_days ELSE NULL END), 1) AS avg_delay_days_for_late_orders
FROM OrderDeliveryStats
GROUP BY customer_state
HAVING total_delivered_orders >= 100
ORDER BY late_order_percentage DESC;