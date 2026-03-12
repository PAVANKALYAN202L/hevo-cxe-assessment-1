-- Check row counts in each table
SELECT COUNT(*) AS customers_count FROM customers;
SELECT COUNT(*) AS orders_count FROM orders;
SELECT COUNT(*) AS feedback_count FROM feedback;
SELECT COUNT(*) AS order_events_count FROM order_events;
-- Verify username extraction
SELECT
    id,
    email,
    username
FROM customers;
