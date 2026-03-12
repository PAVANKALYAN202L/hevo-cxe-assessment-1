-- Insert sample customers

INSERT INTO customers (id, first_name, last_name, email, address)
VALUES
(1, 'Jane', 'Doe', 'jane.doe@gmail.com', '{"city":"New York","country":"USA"}'),
(2, 'John', 'Smith', 'john.smith@yahoo.com', '{"city":"Chicago","country":"USA"}'),
(3, 'Alice', 'Brown', 'alice.brown@outlook.com', '{"city":"Seattle","country":"USA"}'),
(4, 'Bob', 'Wilson', 'bob.wilson@gmail.com', '{"city":"Austin","country":"USA"}'),
(5, 'Carol', 'Taylor', 'carol.taylor@gmail.com', '{"city":"San Diego","country":"USA"}');



-- Insert sample orders

INSERT INTO orders (id, customer_id, status)
VALUES
(1, 1, 'placed'),
(2, 2, 'shipped'),
(3, 3, 'delivered'),
(4, 4, 'cancelled'),
(5, 5, 'delivered');



-- Insert feedback data

INSERT INTO feedback (id, order_id, feedback_comment, rating)
VALUES
(1, 1, 'Good service', 4),
(2, 2, 'Fast delivery', 5),
(3, 3, 'Product quality is great', 5),
(4, 4, 'Order cancelled but support helped', 3),
(5, 5, 'Very satisfied with purchase', 5);