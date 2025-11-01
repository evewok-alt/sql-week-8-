-- Create the database
CREATE DATABASE inventoryDB;
USE inventoryDB;

-- Table: Customers
CREATE TABLE customers (
    customerID INT PRIMARY KEY,
    customerName VARCHAR(60) NOT NULL
);

-- Table: Products
CREATE TABLE products (
    productID INT PRIMARY KEY,
    productName VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

-- Table: Orders
CREATE TABLE orders (
    orderID INT PRIMARY KEY,
    customerID INT NOT NULL,
    FOREIGN KEY (customerID) REFERENCES customers(customerID)
);

-- Table: Order Items (products in each order)
CREATE TABLE order_items (
    orderID INT,
    productID INT,
    quantity INT NOT NULL,
    PRIMARY KEY (orderID, productID),
    FOREIGN KEY (orderID) REFERENCES orders(orderID),
    FOREIGN KEY (productID) REFERENCES products(productID)
);

-- Insert data into Customers
INSERT INTO customers (customerID, customerName)
VALUES
(1, 'Alex M'),
(2, 'John K'),
(3, 'Mary O'),
(4, 'Jane C');

-- Insert data into Products
INSERT INTO products (productID, productName, price)
VALUES
(101, 'Pen', 50.00),
(102, 'Notebook', 100.00),
(103, 'Pencil', 30.00),
(104, 'Marker', 250.00);

-- Insert data into Orders
INSERT INTO orders (orderID, customerID)
VALUES
(1, 1),
(2, 2),
(4, 4);

-- Insert data into Order Items
INSERT INTO order_items (orderID, productID, quantity)
VALUES
(1, 101, 3),
(1, 102, 2),
(1, 103, 1),
(2, 104, 4),
(2, 101, 5),
(4, 102, 6),
(4, 103, 10),
(4, 104, 5);


