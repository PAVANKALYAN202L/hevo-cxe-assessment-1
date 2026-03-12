
-- Two transformations are implemented:
-- Transformation 1 - Create order_events table from orders
CREATE TABLE order_events AS
SELECT
    id AS order_id,
    customer_id,
    status,
    CASE
        WHEN status = 'placed' THEN 'order_placed'
        WHEN status = 'shipped' THEN 'order_shipped'
        WHEN status = 'delivered' THEN 'order_delivered'
        WHEN status = 'cancelled' THEN 'order_cancelled'
        ELSE 'unknown'
    END AS event_type

FROM orders;
-- Transformation 2 - Add username column to customers
ALTER TABLE customers
ADD COLUMN username VARCHAR;
-- Populate username from email & Extract text before '@'
UPDATE customers
SET username = SPLIT_PART(email,'@',1);