-- ============================================
-- Pine Valley Furniture Company Database
-- Student ID: 10316592
-- Name: Julius Yaw Akomani Appiah
-- ============================================

-- ===== PART 1: DDL =====

-- 1. Create Database
CREATE DATABASE PineValleyFC;
USE PineValleyFC;

-- 2. Create Tables
CREATE TABLE Customer_T (
    CustomerID INT(11) NOT NULL,
    CustomerName VARCHAR(25) NOT NULL,
    CustomerAddress VARCHAR(30),
    CustomerCity VARCHAR(20),
    CustomerState CHAR(2),
    CustomerPostalCode VARCHAR(9),
    CONSTRAINT Customer_PK PRIMARY KEY (CustomerID)
);

CREATE TABLE Product_T (
    ProductID INT(11) NOT NULL,
    ProductDescription VARCHAR(50),
    ProductFinish VARCHAR(20),
    ProductStandardPrice DECIMAL(6,2),
    ProductLineID INT(11),
    CONSTRAINT Product_PK PRIMARY KEY (ProductID),
    CONSTRAINT Product_Finish_Check CHECK (
        ProductFinish IN ('Cherry', 'Natural Ash', 'White Ash', 
                         'Red Oak', 'Natural Oak', 'Walnut')
    )
);

CREATE TABLE Order_T (
    OrderID INT(11) NOT NULL,
    OrderDate DATE DEFAULT CURRENT_DATE,
    CustomerID INT(11),
    CONSTRAINT Order_PK PRIMARY KEY (OrderID),
    CONSTRAINT Order_FK FOREIGN KEY (CustomerID) 
        REFERENCES Customer_T(CustomerID) ON DELETE SET NULL
);

CREATE TABLE OrderLine_T (
    OrderID INT(11) NOT NULL,
    ProductID INT(11) NOT NULL,
    OrderedQuantity INT(11),
    CONSTRAINT OrderLine_PK PRIMARY KEY (OrderID, ProductID),
    CONSTRAINT OrderLine_FK1 FOREIGN KEY (OrderID) 
        REFERENCES Order_T(OrderID) ON DELETE CASCADE,
    CONSTRAINT OrderLine_FK2 FOREIGN KEY (ProductID) 
        REFERENCES Product_T(ProductID)
);

-- 3. Add Email Column
ALTER TABLE Customer_T 
ADD COLUMN CustomerEmail VARCHAR(50);

-- 4. Create Index
CREATE INDEX idx_product_price ON Product_T(ProductStandardPrice);

-- ===== PART 2: DML =====

-- Insert Customer_T (5+ records)
INSERT INTO Customer_T VALUES
(1100, 'John Mensah', '123 Independence Ave', 'Accra', 'AA', '00233', 'john.mensah@email.com'),
(1101, 'Mary Asante', '45 Liberation Road', 'Kumasi', 'KS', '00234', 'mary.asante@email.com'),
(1102, 'YOUR_NAME', '78 Castle Road', 'Cape Coast', 'CC', '00235', 'julius.crossmark@gmail.com'),
(1103, 'Kwame Ofori', '12 Market Street', 'Tema', 'AA', '00236', 'kwame.ofori@email.com'),
(1104, 'Ama Serwaa', '89 Beach Road', 'Takoradi', 'WR', '00237', 'ama.serwaa@email.com'),
(1105, 'Kofi Annan', '234 Education Ridge', 'Sunyani', 'BR', '00238', 'kofi.annan@email.com');

-- Insert Product_T
INSERT INTO Product_T VALUES
(2001, 'Cherry Dining Table', 'Cherry', 800.00, 101),
(2002, 'Oak Office Desk', 'Red Oak', 450.00, 102),
(2003, 'Ash Coffee Table', 'Natural Ash', 250.00, 101),
(2004, 'Walnut Bookshelf', 'Walnut', 380.00, 103),
(2005, 'White Ash Chair', 'White Ash', 120.00, 102),
(2006, 'Cherry Dining Table', 'Cherry', 800.00, 101);

-- Insert Order_T
INSERT INTO Order_T VALUES
(3001, '2024-01-15', 1100),
(3002, '2024-02-20', 1101),
(3003, '2024-03-10', 1102),
(3004, '2024-04-05', 1103),
(3005, '2024-05-12', 1104),
(3006, '2022-12-01', 1105);

-- Insert OrderLine_T
INSERT INTO OrderLine_T VALUES
(3001, 2001, 2),
(3001, 2005, 4),
(3002, 2002, 1),
(3002, 2004, 2),
(3003, 2003, 3),
(3004, 2006, 1),
(3005, 2001, 5),
(3005, 2002, 4);

-- ===== SELECTION QUERIES =====

-- Query 1: Filtering & Sorting
SELECT CustomerName, CustomerCity, CustomerState
FROM Customer_T
WHERE CustomerCity IN ('Accra', 'Tema', 'Kumasi')
ORDER BY CustomerName ASC;

-- Query 2: Aggregate Functions
SELECT 
    MAX(ProductStandardPrice) AS Max_Price,
    MIN(ProductStandardPrice) AS Min_Price,
    AVG(ProductStandardPrice) AS Avg_Price
FROM Product_T;

-- Query 3: Inner Join
SELECT o.OrderID, c.CustomerName
FROM Order_T o
INNER JOIN Customer_T c ON o.CustomerID = c.CustomerID;

-- Query 4: Group By & Having
SELECT 
    ProductID,
    SUM(OrderedQuantity) AS TotalQuantityOrdered
FROM OrderLine_T
GROUP BY ProductID
HAVING SUM(OrderedQuantity) > 10;

-- Update Statement
UPDATE Customer_T 
SET CustomerCity = 'Koforidua' 
WHERE CustomerID = 1100;

-- Delete Statement
DELETE FROM Order_T 
WHERE OrderDate < '2023-01-01';

-- ===== PART 3: DCL =====

-- Grant Permissions
CREATE USER IF NOT EXISTS 'Sales_Clerk'@'localhost' IDENTIFIED BY 'password123';
GRANT SELECT, INSERT ON PineValleyFC.Order_T TO 'Sales_Clerk'@'localhost';

-- Revoke Permissions
REVOKE DELETE ON PineValleyFC.Product_T FROM 'Sales_Clerk'@'localhost';

FLUSH PRIVILEGES;

-- ===== VERIFICATION QUERIES =====

-- Show all tables
SHOW TABLES;

-- Verify data remains after deletion
SELECT * FROM Order_T;
SELECT * FROM Customer_T;
SELECT * FROM Product_T;
SELECT * FROM OrderLine_T;

-- Show index created
SHOW INDEX FROM Product_T;