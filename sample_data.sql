/* ============================================================
   SAMPLE DATA FILE
   File: sample_data.sql
   Description: Inserts initial sample data into ecommerce_db
   ============================================================ */

USE ecommerce_db;


/* ------------------------------------------------------------
   1️⃣ INSERT CUSTOMERS
   ------------------------------------------------------------ */
INSERT INTO customers (name, email)
VALUES 
('Amit Kumar', 'amit@email.com'),
('Neha Singh', 'neha@email.com');


/* ------------------------------------------------------------
   2️⃣ INSERT PRODUCTS
   ------------------------------------------------------------ */
INSERT INTO products (product_name, price, stock)
VALUES
('Laptop', 50000.00, 5),
('Mouse', 500.00, 50),
('Keyboard', 1500.00, 20);


/* ------------------------------------------------------------
   3️⃣ INSERT ORDERS
   ------------------------------------------------------------ */
INSERT INTO orders (customer_id, status)
VALUES 
(1, 'Completed'),
(2, 'Pending');


/* ------------------------------------------------------------
   4️⃣ INSERT ORDER ITEMS
   ------------------------------------------------------------ */
INSERT INTO order_items (order_id, product_id, quantity)
VALUES
(1, 1, 1),   -- Order 1 → 1 Laptop
(1, 2, 2),   -- Order 1 → 2 Mouse
(2, 3, 1);   -- Order 2 → 1 Keyboard


/* ------------------------------------------------------------
   5️⃣ INSERT PAYMENTS
   ------------------------------------------------------------ */
INSERT INTO payments (order_id, amount)
VALUES
(1, 51000.00);


/* ============================================================
   SAMPLE DATA INSERTION COMPLETE
   ============================================================ */
