-- =========================================
-- CREATE DATABASE
-- =========================================

CREATE DATABASE ecommerce;

USE ecommerce;

-- =========================================
-- CREATE TABLE: customers
-- =========================================

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    address VARCHAR(255)
);

-- =========================================
-- CREATE TABLE: products
-- =========================================

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10,2),
    description VARCHAR(255)
);

-- =========================================
-- CREATE TABLE: orders
-- =========================================

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),

    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- =========================================
-- INSERT SAMPLE DATA INTO customers
-- =========================================

INSERT INTO customers (name, email, address)
VALUES
('Alice', 'alice@gmail.com', 'Chennai'),
('Bob', 'bob@gmail.com', 'Bangalore'),
('Charlie', 'charlie@gmail.com', 'Hyderabad');

-- =========================================
-- INSERT SAMPLE DATA INTO products
-- =========================================

INSERT INTO products (name, price, description)
VALUES
('Product A', 50.00, 'Mobile Accessories'),
('Product B', 30.00, 'Bluetooth Speaker'),
('Product C', 40.00, 'Wireless Mouse'),
('Product D', 70.00, 'Gaming Keyboard');

-- =========================================
-- INSERT SAMPLE DATA INTO orders
-- =========================================

INSERT INTO orders (customer_id, order_date, total_amount)
VALUES
(1, '2026-05-01', 200.00),
(2, '2026-05-05', 120.00),
(1, '2026-05-08', 300.00),
(3, '2026-04-15', 180.00);

-- =========================================
-- QUERY 1
-- Retrieve customers who placed orders
-- in the last 30 days
-- =========================================

SELECT DISTINCT customers.*
FROM customers
JOIN orders
ON customers.id = orders.customer_id
WHERE order_date >= CURDATE() - INTERVAL 30 DAY;

-- =========================================
-- QUERY 2
-- Get total amount of orders by each customer
-- =========================================

SELECT customers.name,
       SUM(orders.total_amount) AS total_orders
FROM customers
JOIN orders
ON customers.id = orders.customer_id
GROUP BY customers.name;

-- =========================================
-- QUERY 3
-- Update Product C price to 45.00
-- =========================================

UPDATE products
SET price = 45.00
WHERE name = 'Product C';

-- =========================================
-- QUERY 4
-- Add discount column to products table
-- =========================================

ALTER TABLE products
ADD discount DECIMAL(5,2);

-- =========================================
-- QUERY 5
-- Retrieve top 3 highest priced products
-- =========================================

SELECT *
FROM products
ORDER BY price DESC
LIMIT 3;

-- =========================================
-- CREATE order_items TABLE
-- =========================================

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,

    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- =========================================
-- INSERT SAMPLE DATA INTO order_items
-- =========================================

INSERT INTO order_items (order_id, product_id, quantity)
VALUES
(1, 1, 2),
(1, 2, 1),
(2, 3, 1),
(3, 1, 3),
(4, 4, 1);

-- =========================================
-- QUERY 6
-- Retrieve customers who ordered Product A
-- =========================================

SELECT DISTINCT customers.name
FROM customers
JOIN orders
ON customers.id = orders.customer_id
JOIN order_items
ON orders.id = order_items.order_id
JOIN products
ON products.id = order_items.product_id
WHERE products.name = 'Product A';

-- =========================================
-- QUERY 7
-- Retrieve customer name and order date
-- =========================================

SELECT customers.name,
       orders.order_date
FROM customers
JOIN orders
ON customers.id = orders.customer_id;

-- =========================================
-- QUERY 8
-- Retrieve orders with total amount > 150
-- =========================================

SELECT *
FROM orders
WHERE total_amount > 150.00;

-- =========================================
-- QUERY 9
-- Display normalized order_items table
-- =========================================

SELECT * FROM order_items;

-- =========================================
-- QUERY 10
-- Retrieve average total of all orders
-- =========================================

SELECT AVG(total_amount) AS average_order_total
FROM orders;