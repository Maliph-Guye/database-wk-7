-- Question1 : 1NF
-- USE salesdb;
CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    customer_firstName VARCHAR(100),
    customer_lastName VARCHAR(100)
);

-- Then create the product table
CREATE TABLE product (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    product_detail VARCHAR(100),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

-- Insert corrected customer data
INSERT INTO customer (customer_id, customer_firstName, customer_lastName) VALUES
(101, "John", "Doe"),
(102, "Jane", "Smith"),
(103, "Emily", "Clark"); 

-- Insert product data
INSERT INTO product (customer_id, product_detail) VALUES
(101, "Laptop"),
(101, "Mouse"),
(102, "Tablet"),
(102, "Keyboard"),
(102, "Mouse"),
(103, "Phone");


-- QUESTION 2: 2NF

CREATE TABLE order_details (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

CREATE TABLE OrderItems (
    order_id INT,
    Product VARCHAR(100),
    Quantity INT,
    PRIMARY KEY (order_id, Product),
    FOREIGN KEY (order_id) REFERENCES order_details(order_id)
);

-- Insert into Orders table
INSERT INTO order_details (order_id, customer_name) VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

-- Insert into OrderItems table 
INSERT INTO OrderItems (order_id, Product, Quantity) VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);
