-- Customers table

CREATE TABLE customers (
    id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    address JSON
);


-- Orders table

CREATE TABLE orders (
    id INT PRIMARY KEY,
    customer_id INT,
    status VARCHAR(50),

    CONSTRAINT fk_customer
    FOREIGN KEY (customer_id)
    REFERENCES customers(id)
);


-- Feedback table

CREATE TABLE feedback (
    id INT PRIMARY KEY,
    order_id INT UNIQUE,
    feedback_comment TEXT,
    rating INT,

    CONSTRAINT fk_order
    FOREIGN KEY (order_id)
    REFERENCES orders(id)
);