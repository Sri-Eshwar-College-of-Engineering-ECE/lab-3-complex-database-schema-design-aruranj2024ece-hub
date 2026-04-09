-- Create tables
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    attributes JSONB,
    stock_quantity INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2),
    status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    price_at_time DECIMAL(10,2) NOT NULL
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50),
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample data
INSERT INTO users (name, email) VALUES
    ('John Doe', 'john@example.com'),
    ('Jane Smith', 'jane@example.com'),
    ('Bob Wilson', 'bob@example.com');

INSERT INTO products (name, price, attributes, stock_quantity) VALUES
    ('Laptop', 999.99, '{"brand": "Dell", "ram": "16GB", "storage": "512GB SSD"}', 10),
    ('Smartphone', 599.99, '{"brand": "Samsung", "color": "Black", "storage": "128GB"}', 15),
    ('Headphones', 79.99, '{"brand": "Sony", "wireless": true, "color": "White"}', 30),
    ('Mouse', 29.99, '{"brand": "Logitech", "type": "Wireless", "dpi": 1600}', 25),
    ('Keyboard', 89.99, '{"brand": "Mechanical", "type": "RGB", "layout": "US"}', 20);

INSERT INTO orders (user_id, total_amount, status) VALUES
    (1, 1079.98, 'completed'),
    (2, 679.98, 'pending'),
    (1, 79.99, 'shipped'),
    (3, 119.98, 'completed');

INSERT INTO order_items (order_id, product_id, quantity, price_at_time) VALUES
    (1, 1, 1, 999.99),
    (1, 4, 2, 29.99),
    (2, 2, 1, 599.99),
    (2, 3, 1, 79.99),
    (3, 3, 1, 79.99),
    (4, 4, 2, 29.99),
    (4, 5, 1, 89.99);

INSERT INTO payments (order_id, amount, payment_method) VALUES
    (1, 1079.98, 'credit_card'),
    (2, 679.98, 'paypal'),
    (3, 79.99, 'credit_card'),
    (4, 119.98, 'debit_card');

-- Display all tables with proper string literals
SELECT '=== USERS TABLE ===' AS table_header;
SELECT * FROM users;

SELECT '=== PRODUCTS TABLE ===' AS table_header;
SELECT product_id, name, price, attributes, stock_quantity FROM products;

SELECT '=== ORDERS TABLE ===' AS table_header;
SELECT * FROM orders;

SELECT '=== ORDER_ITEMS TABLE ===' AS table_header;
SELECT * FROM order_items;

SELECT '=== PAYMENTS TABLE ===' AS table_header;
SELECT * FROM payments;

-- Additional queries to demonstrate JSONB capabilities
SELECT '=== PRODUCTS WITH JSONB ATTRIBUTES QUERY ===' AS table_header;
SELECT 
    name,
    price,
    attributes->>'brand' AS brand,
    attributes->>'color' AS color
FROM products 
WHERE attributes->>'brand' = 'Sony';