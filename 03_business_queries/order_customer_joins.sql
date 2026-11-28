USE saas_ecommerce;

-- 1. Itemized order details across users, stores, and products
SELECT 
    o.order_id,
    u.full_name AS customer_name,
    s.store_name,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS line_total,
    o.order_status
FROM orders o
INNER JOIN users u ON o.customer_id = u.user_id
INNER JOIN stores s ON o.store_id = s.store_id
INNER JOIN order_items oi ON o.order_id = oi.order_id
INNER JOIN products p ON oi.product_id = p.product_id
ORDER BY o.order_id, p.product_name;

-- 2. Total spend per customer (includes customers with 0 completed orders)
SELECT 
    u.user_id,
    u.full_name AS customer_name,
    u.email,
    COUNT(o.order_id) AS completed_orders,
    COALESCE(SUM(o.total_amount), 0.00) AS total_spent
FROM users u
LEFT JOIN orders o 
    ON u.user_id = o.customer_id 
    AND o.order_status = 'COMPLETED'
WHERE u.role = 'CUSTOMER'
GROUP BY u.user_id, u.full_name, u.email
ORDER BY total_spent DESC;

-- 3. Store owners and their active product listings
SELECT 
    s.store_name,
    s.subscription_tier,
    u.full_name AS owner_name,
    p.product_name,
    p.category,
    p.price,
    p.stock_quantity
FROM stores s
INNER JOIN users u ON s.owner_id = u.user_id
LEFT JOIN products p ON s.store_id = p.store_id
ORDER BY s.store_name, p.price DESC;

-- 4. Orders with failed or missing payments
SELECT 
    o.order_id,
    u.full_name AS customer_name,
    u.email,
    s.store_name,
    o.total_amount,
    o.order_status,
    COALESCE(pay.payment_method, 'NONE') AS payment_method,
    COALESCE(pay.payment_status, 'UNPAID') AS payment_status
FROM orders o
INNER JOIN users u ON o.customer_id = u.user_id
INNER JOIN stores s ON o.store_id = s.store_id
LEFT JOIN payments pay ON o.order_id = pay.order_id
WHERE pay.payment_status = 'FAILED' OR pay.payment_status IS NULL;