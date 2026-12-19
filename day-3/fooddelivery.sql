CREATE DATABASE FoodDeliveryDB;
USE FoodDeliveryDB;
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    Restaurant VARCHAR(50),
    Amount DECIMAL(10,2),
    DeliveryFee DECIMAL(10,2),
    Status VARCHAR(20),
    Rating DECIMAL(2,1) NULL
);
INSERT INTO Orders VALUES
(301, 'Arun', 'Pizza Hub', 850, 40, 'Delivered', 4.5),
(302, 'Priya', 'Burger King', 450, 30, 'Delivered', 4.2),
(303, 'Kavin', 'Spice Kitchen', 1200, 50, 'Cancelled', NULL),
(304, 'Divya', 'Pizza Hub', 950, 40, 'Delivered', 4.8),
(305, 'Ravi', 'Royal Biryani', 650, 35, 'Pending', NULL),
(306, 'Meena', 'Burger King', 300, 25, 'Delivered', 3.8),
(307, 'Suresh', 'Spice Kitchen', 1500, 60, 'Delivered', 4.9),
(308, 'Kavya', 'Royal Biryani', 750, 35, 'Cancelled', NULL),
(309, 'Rajesh', 'Pizza Hub', 1800, 70, 'Delivered', 4.7),
(310, 'Anitha', 'Spice Kitchen', 550, 30, 'Pending', NULL);
SELECT * FROM Orders;

SELECT *FROM Orders
WHERE Amount BETWEEN 500 AND 1500
AND Status = 'Delivered'
AND Rating >= 4.5
AND Restaurant <> 'Burger King';

SELECT CustomerName,
       Restaurant,
       (Amount + DeliveryFee) AS Total_Payable
FROM Orders
WHERE Status = 'Delivered'
ORDER BY Total_Payable DESC
LIMIT 3;

SELECT
    SUM(Amount + DeliveryFee) AS Total_Revenue,
    AVG(Amount) AS Average_Order_Amount,
    MAX(Amount) AS Maximum_Order_Amount,
    COUNT(*) AS Number_of_Delivered_Orders
FROM Orders
WHERE Status = 'Delivered'
AND Restaurant IN ('Pizza Hub', 'Spice Kitchen');

SELECT *
FROM Orders
WHERE (Restaurant LIKE 'P%' OR Restaurant LIKE '%Kitchen')
AND Rating IS NOT NULL
AND DeliveryFee > 30
ORDER BY Rating DESC, Amount ASC;

UPDATE Orders
SET DeliveryFee = 0
WHERE Status = 'Delivered'
AND Amount > 1000
AND Rating > 4.5;

DELETE FROM Orders
WHERE Status = 'Cancelled'
AND Rating IS NULL
AND Amount < 1000;

SELECT *
FROM Orders
WHERE Status = 'Cancelled'
AND Rating IS NULL
AND Amount < 1000;
