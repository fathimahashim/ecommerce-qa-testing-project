-- ============================================================
-- SQL Validation Queries — E-commerce Mini Store QA Testing
-- Purpose: Confirm data integrity for orders, inventory, and
-- payments across positive, negative, and edge-case scenarios.
-- Run against the application's PostgreSQL (Neon) database.
--
-- NOTE: Table/column names below (orders, order_items, products,
-- payments, cart_items) are assumed based on a typical e-commerce
-- schema. Adjust to match your actual PostgreSQL schema before running.
-- ============================================================

-- ------------------------------------------------------------
-- 1. ORDER TOTAL INTEGRITY
-- Confirm order.total matches the sum of its line items.
-- Expected result: 0 rows (no mismatches)
-- ------------------------------------------------------------
SELECT
    o.id AS order_id,
    o.total AS order_total,
    SUM(oi.quantity * oi.unit_price) AS calculated_total
FROM orders o
JOIN order_items oi ON oi.order_id = o.id
GROUP BY o.id, o.total
HAVING o.total <> SUM(oi.quantity * oi.unit_price);


-- ------------------------------------------------------------
-- 2. ORPHANED ORDER ITEMS
-- Confirm no order_items exist without a valid parent order.
-- Expected result: 0 rows
-- ------------------------------------------------------------
SELECT oi.*
FROM order_items oi
LEFT JOIN orders o ON o.id = oi.order_id
WHERE o.id IS NULL;


-- ------------------------------------------------------------
-- 3. INVENTORY DECREMENT ACCURACY
-- Confirm product stock correctly decreases after a purchase.
-- Compare stock before/after against quantity ordered.
-- (Run once before, once after checkout, diff manually or via snapshot table)
-- ------------------------------------------------------------
SELECT
    p.id AS product_id,
    p.name,
    p.stock AS current_stock
FROM products p
WHERE p.id IN (
    SELECT DISTINCT product_id FROM order_items
    WHERE order_id = :test_order_id
);


-- ------------------------------------------------------------
-- 4. NEGATIVE / IMPOSSIBLE STOCK VALUES
-- Inventory should never go negative — flags a bug if found.
-- Expected result: 0 rows
-- ------------------------------------------------------------
SELECT id, name, stock
FROM products
WHERE stock < 0;


-- ------------------------------------------------------------
-- 5. CANCELLED ORDERS — INVENTORY RESTORED
-- Confirm stock is correctly restored when an order is cancelled.
-- Expected: stock_after_cancel = stock_before_purchase
-- ------------------------------------------------------------
SELECT
    o.id AS order_id,
    o.status,
    oi.product_id,
    oi.quantity,
    p.stock AS current_stock
FROM orders o
JOIN order_items oi ON oi.order_id = o.id
JOIN products p ON p.id = oi.product_id
WHERE o.status = 'cancelled';


-- ------------------------------------------------------------
-- 6. NO ORPHANED PAYMENTS
-- Every payment record should map to a valid order.
-- Expected result: 0 rows
-- ------------------------------------------------------------
SELECT pay.*
FROM payments pay
LEFT JOIN orders o ON o.id = pay.order_id
WHERE o.id IS NULL;


-- ------------------------------------------------------------
-- 7. PAYMENT STATUS vs ORDER STATUS CONSISTENCY
-- An order marked 'paid' must have a corresponding successful payment.
-- Expected result: 0 rows (flags inconsistency)
-- ------------------------------------------------------------
SELECT o.id AS order_id, o.status AS order_status, pay.status AS payment_status
FROM orders o
JOIN payments pay ON pay.order_id = o.id
WHERE o.status = 'paid' AND pay.status <> 'success';


-- ------------------------------------------------------------
-- 8. DUPLICATE ORDERS (double-submit / race condition check)
-- Same user, same cart contents, submitted within a short window.
-- Expected result: 0 rows, or flags a bug if found.
-- ------------------------------------------------------------
SELECT user_id, total, COUNT(*) AS duplicate_count,
       array_agg(id) AS order_ids,
       array_agg(created_at) AS timestamps
FROM orders
GROUP BY user_id, total, DATE_TRUNC('minute', created_at)
HAVING COUNT(*) > 1;


-- ------------------------------------------------------------
-- 9. EDGE CASE — ZERO OR NEGATIVE QUANTITY LINE ITEMS
-- Order items should never have quantity <= 0.
-- Expected result: 0 rows
-- ------------------------------------------------------------
SELECT * FROM order_items WHERE quantity <= 0;


-- ------------------------------------------------------------
-- 10. USERS WITH CARTS BUT NO ORDERS (abandoned cart check)
-- Useful for UAT scenario: "user adds item, session expires mid-checkout"
-- ------------------------------------------------------------
SELECT c.user_id, COUNT(c.id) AS cart_items, MAX(c.updated_at) AS last_activity
FROM cart_items c
LEFT JOIN orders o ON o.user_id = c.user_id
WHERE o.id IS NULL
GROUP BY c.user_id;
