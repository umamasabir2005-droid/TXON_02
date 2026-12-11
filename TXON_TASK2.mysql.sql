CREATE DATABASE TXON_02;
USE TXON_02;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10,2),
    status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
INSERT INTO Customers VALUES
(1, 'Ali Khan', 'Lahore'),
(2, 'Sara Ahmed', 'Karachi'),
(3, 'Ahmed Raza', 'Islamabad'),
(4, 'Ayesha Noor', 'Lahore'),
(5, 'Usman Ali', 'Multan'),
(6, 'Fatima Khan', 'Faisalabad');

INSERT INTO Orders VALUES
(101, 1, '2026-01-05', 5000, 'Completed'),
(102, 2, '2026-01-07', 7500, 'Completed'),
(103, 1, '2026-01-10', 3000, 'Pending'),
(104, 3, '2026-01-12', 9000, 'Completed'),
(105, 4, '2026-01-15', 4500, 'Cancelled'),
(106, 2, '2026-01-18', 6000, 'Completed'),
(107, 5, '2026-01-20', 2500, 'Pending'),
(108, 3, '2026-01-22', 8000, 'Completed'),
(109, 1, '2026-01-25', 4000, 'Completed'),
(110, 4, '2026-01-28', 5500, 'Pending');

SELECT *
FROM Orders
WHERE status = 'Completed'
ORDER BY amount DESC
LIMIT 5;

SELECT
    AVG(amount) AS Average_Order_Value
FROM Orders;

SELECT
    c.city,
    SUM(o.amount) AS Total_Sales,
    COUNT(o.order_id) AS Total_Orders
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.city;
SELECT
    c.city,
    SUM(o.amount) AS Total_Sales
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.city
HAVING SUM(o.amount) > 10000;

SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.amount
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id;
SELECT
    c.customer_name,
    COUNT(o.order_id) AS Total_Orders,
    SUM(o.amount) AS Total_Purchase
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY Total_Purchase DESC;

SELECT
    c.customer_name,
    o.order_id,
    o.amount,
    o.status
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;