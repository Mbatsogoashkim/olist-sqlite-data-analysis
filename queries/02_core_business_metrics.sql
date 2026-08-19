SELECT 
    COUNT(DISTINCT o.order_id) AS total_delivered_orders,
    ROUND(SUM(i.price), 2) AS total_product_revenue,
    ROUND(SUM(i.freight_value), 2) AS total_freight_revenue,
    ROUND(SUM(i.price + i.freight_value), 2) AS grand_total_revenue,
    ROUND(AVG(i.price), 2) AS avg_item_price,
    ROUND(SUM(i.price) / COUNT(DISTINCT o.order_id), 2) AS average_order_value
FROM orders o
JOIN order_items i ON o.order_id = i.order_id
WHERE o.order_status = 'delivered';

SELECT 
    strftime('%Y-%m', o.order_purchase_timestamp) AS year_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(i.price), 2) AS monthly_revenue
FROM orders o
JOIN order_items i ON o.order_id = i.order_id
WHERE o.order_status = 'delivered'
GROUP BY year_month
ORDER BY year_month ASC;


SELECT 
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(i.price), 2) AS total_product_revenue,
    ROUND(SUM(i.freight_value), 2) AS total_shipping_revenue,
    ROUND(SUM(i.price) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM orders o
JOIN order_items i ON o.order_id = i.order_id
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY total_product_revenue DESC;


SELECT 
    t.product_category_name_english AS category_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(i.item_id) AS total_items_sold,
    ROUND(SUM(i.price), 2) AS total_revenue,
    ROUND(AVG(i.price), 2) AS avg_item_price
FROM orders o
JOIN order_items i ON o.order_id = i.order_id
JOIN products p ON i.product_id = p.product_id
JOIN product_category_name_translation t ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY t.product_category_name_english
ORDER BY total_revenue DESC
LIMIT 10;


SELECT 
    t.product_category_name_english AS category_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(i.order_item_id) AS total_items_sold,
    ROUND(SUM(i.price), 2) AS total_revenue,
    ROUND(AVG(i.price), 2) AS avg_item_price
FROM orders o
JOIN order_items i ON o.order_id = i.order_id
JOIN products p ON i.product_id = p.product_id
JOIN product_category_name_translation t ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY t.product_category_name_english
ORDER BY total_revenue DESC
LIMIT 10;