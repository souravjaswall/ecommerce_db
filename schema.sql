/* ============================================================
   DATABASE SCHEMA FOR SIMPLE E-COMMERCE SYSTEM
   File: schema.sql
   Description: Defines database structure including tables,
                primary keys, foreign keys, and constraints.
   ============================================================ */

/* ------------------------------------------------------------
   1️⃣ CREATE DATABASE
   ------------------------------------------------------------ */
CREATE DATABASE IF NOT EXISTS ecommerce_db;

-- Select the database to use
USE ecommerce_db;


/* ------------------------------------------------------------
   2️⃣ CUSTOMERS TABLE
   Stores customer information
   ------------------------------------------------------------ */
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    -- Unique ID for each customer (Auto increments automatically)

    name VARCHAR(100) NOT NULL,
    -- Customer full name (Cannot be NULL)

    email VARCHAR(100) UNIQUE,
    -- Email must be unique (No duplicate emails allowed)

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    -- Stores account creation time automatically
);


/* ------------------------------------------------------------
   3️⃣ PRODUCTS TABLE
   Stores product details
   ------------------------------------------------------------ */
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    -- Unique product identifier

    product_name VARCHAR(100) NOT NULL,
    -- Name of the product (Required)

    price DECIMAL(10,2) NOT NULL,
    -- Product price (Example: 99999.99 max)

    stock INT NOT NULL
    -- Available quantity in inventory
);


/* ------------------------------------------------------------
   4️⃣ ORDERS TABLE
   Stores order details placed by customers
   ------------------------------------------------------------ */
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    -- Unique order ID

    customer_id INT,
    -- References customer who placed the order

    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    -- Date when order was placed

    status VARCHAR(50) DEFAULT 'Pending',
    -- Order status (Pending, Shipped, Delivered, Cancelled)

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
    -- If customer is deleted, related orders are deleted
);


/* ------------------------------------------------------------
   5️⃣ ORDER_ITEMS TABLE
   Junction table (Many-to-Many relationship)
   Connects orders and products
   ------------------------------------------------------------ */
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    -- Unique ID for each order item

    order_id INT,
    -- References order

    product_id INT,
    -- References product

    quantity INT NOT NULL,
    -- Quantity of product in the order

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
        ON DELETE CASCADE,

    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
        ON DELETE CASCADE
);


/* ------------------------------------------------------------
   6️⃣ PAYMENTS TABLE
   Stores payment information for orders
   ------------------------------------------------------------ */
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    -- Unique payment ID

    order_id INT,
    -- References related order

    amount DECIMAL(10,2),
    -- Payment amount

    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    -- Date of payment

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
        ON DELETE CASCADE
);


/* ============================================================
   SCHEMA CREATION COMPLETE
   ============================================================ */
