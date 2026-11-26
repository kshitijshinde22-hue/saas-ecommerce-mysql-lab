USE saas_ecommerce;

INSERT INTO users (full_name, email, role) VALUES
('Rohan Deshmukh', 'rohan@techvault.in', 'MERCHANT'),
('Priya Kulkarni', 'priya@urbanwear.in', 'MERCHANT'),
('Amit Patil', 'amit.patil@gmail.com', 'CUSTOMER'),
('Sneha Joshi', 'sneha.joshi@gmail.com', 'CUSTOMER'),
('Vikram Kale', 'vikram.kale@gmail.com', 'CUSTOMER');

INSERT INTO stores (owner_id, store_name, subscription_tier) VALUES
(1, 'TechVault Store', 'PRO'),
(2, 'UrbanWear Studio', 'ENTERPRISE');

INSERT INTO products (store_id, product_name, category, price, stock_quantity) VALUES
(1, 'Mechanical Keyboard', 'Electronics', 4500.00, 25),
(1, 'USB-C Multiport Hub', 'Accessories', 1800.00, 50),
(2, 'Oversized Cotton Hoodie', 'Apparel', 2200.00, 40),
(2, 'Minimalist Black Cap', 'Apparel', 799.00, 60);

INSERT INTO orders (customer_id, store_id, order_status, total_amount) VALUES
(3, 1, 'COMPLETED', 6300.00),
(4, 2, 'COMPLETED', 2200.00),
(5, 1, 'CANCELLED', 4500.00),
(3, 2, 'COMPLETED', 2999.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 4500.00),
(1, 2, 1, 1800.00),
(2, 3, 1, 2200.00),
(3, 1, 1, 4500.00),
(4, 3, 1, 2200.00),
(4, 4, 1, 799.00);

INSERT INTO payments (order_id, payment_method, payment_status) VALUES
(1, 'UPI', 'SUCCESS'),
(2, 'CARD', 'SUCCESS'),
(3, 'UPI', 'FAILED'),
(4, 'NETBANKING', 'SUCCESS');