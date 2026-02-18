/* ============================================================
   QUERIES FILE
   File: queries.sql
   Description: Demonstrates SELECT, WHERE, JOIN, COUNT,
                SUM, and GROUP BY operations
   ============================================================ */

USE ecommerce_db;


/* ------------------------------------------------------------
   1️⃣ SELECT + SUM
   Calculate Total Revenue
   ------------------------------------------------------------ */
SELECT SUM(amount) AS total_revenue
FROM payments;


/* ------------------------------------------------------------
   2️⃣ SELECT + WHERE
   Show Pending Orders
   ------------------------------------------------------------ */
SELECT *
FROM orders
WHERE status = 'Pending';


/* ------------------------------------------------------------
   3️⃣ SELECT + WHERE
   Show Products Costing More Than 1000
   ------------------------------------------------------------ */
SELECT product_name, price
FROM products
WHERE price > 1000;


/* ------------------------------------------------------------
   4️⃣ SELECT + WHERE
   Show Completed Orders
   ------------------------------------------------------------ */
SELECT *
FROM orders
WHERE status = 'Completed';


/* ------------------------------------------------------------
   5️⃣ SELECT + COUNT
   Count Total Customers
   ------------------------------------------------------------ */
SELECT COUNT(*) AS total_customers
FROM customers;


/* ------------------------------------------------------------
   6️⃣ SELECT + WHERE (Only Order IDs)
   ------------------------------------------------------------ */
SELECT order_id
FROM orders
WHERE status = 'Pending';


/* ------------------------------------------------------------
   7️⃣ JOIN Example
   Show Orders with Customer Name
   ------------------------------------------------------------ */
SELECT 
    o.order_id,
    c.name AS customer_name,
    o.status
FROM orders o
JOIN customers c 
    ON o.customer_id = c.customer_id;


/* ------------------------------------------------------------
   8️⃣ GROUP BY + SUM
   Total Payment per Order
   ------------------------------------------------------------ */
SELECT 
    order_id,
    SUM(amount) AS total_paid
FROM payments
GROUP BY order_id;


/* ------------------------------------------------------------
   9️⃣ GROUP BY + COUNT
   Number of Orders by Status
   ------------------------------------------------------------ */
SELECT 
    status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY status;


/* ============================================================
   QUERIES EXECUTION COMPLETE
   ============================================================ */
