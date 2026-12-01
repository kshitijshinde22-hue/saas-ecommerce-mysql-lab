USE saas_ecommerce;

-- 1. Store-wise order breakdown and completed revenue
SELECT 
    s.store_name,
    s.subscription_tier,
    COUNT(o.order_id) AS total_orders,
    SUM(CASE WHEN o.order_status = 'COMPLETED' THEN 1 ELSE 0 END) AS completed_orders,
    SUM(CASE WHEN o.order_status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_orders,
    COALESCE(SUM(CASE WHEN o.order_status = 'COMPLETED' THEN o.total_amount ELSE 0 END), 0.00) AS net_revenue,
    ROUND(AVG(CASE WHEN o.order_status = 'COMPLETED' THEN o.total_amount END), 2) AS avg_order_value
FROM stores s
LEFT JOIN orders o ON s.store_id = o.store_id
GROUP BY s.store_id, s.store_name, s.subscription_tier
ORDER BY net_revenue DESC;

-- 2. Stores generating more than 5,000 in completed sales
SELECT 
    s.store_name,
    COUNT(o.order_id) AS completed_orders,
    SUM(o.total_amount) AS total_revenue
FROM stores s
INNER JOIN orders o ON s.store_id = o.store_id
WHERE o.order_status = 'COMPLETED'
GROUP BY s.store_id, s.store_name
HAVING SUM(o.total_amount) > 5000.00;

-- 3. Units sold and revenue by product category
SELECT 
    p.category,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.unit_price) AS category_revenue
FROM products p
INNER JOIN order_items oi ON p.product_id = oi.product_id
INNER JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'COMPLETED'
GROUP BY p.category
ORDER BY category_revenue DESC;

-- 4. Payment method success and failure summary
SELECT 
    payment_method,
    COUNT(*) AS total_attempts,
    SUM(CASE WHEN payment_status = 'SUCCESS' THEN 1 ELSE 0 END) AS successful_payments,
    SUM(CASE WHEN payment_status = 'FAILED' THEN 1 ELSE 0 END) AS failed_payments
FROM payments
GROUP BY payment_method
ORDER BY total_attempts DESC;