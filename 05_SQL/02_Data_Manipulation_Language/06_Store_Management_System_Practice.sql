USE master;
GO

CREATE DATABASE StoreDB;
GO

USE StoreDB;
GO


-- =============================================
-- 1. Create Table
-- =============================================

CREATE TABLE Products
(
    ProductId INT NOT NULL,
    ProductName NVARCHAR(100) NOT NULL,
    Category NVARCHAR(50) NOT NULL,
    Price DECIMAL(10, 2) NOT NULL,
    Stock INT NOT NULL,
    IsActive BIT NOT NULL,
    Description NVARCHAR(200) NULL,

    PRIMARY KEY (ProductId)
);
GO


-- =============================================
-- 2. INSERT INTO
-- =============================================

-- Insert without specifying column names
INSERT INTO Products
VALUES
(
    1, N'Mango', N'Fruit', 25.99, 3, 1, N'Very tasty'
);


-- Insert with all column names
INSERT INTO Products
(
    ProductId, ProductName, Category,
    Price, Stock, IsActive, Description
)
VALUES
(
    2, N'Big Mango', N'Fruit',
    29.99, 2, 0, N'Very tasty'
);


-- Insert using a different column order
INSERT INTO Products
(
    ProductId, ProductName, Category,
    Price, Stock, Description, IsActive
)
VALUES
(
    3, N'Small Mango', N'Fruit',
    20.99, 1, NULL, 1
);


-- Insert into selected columns
INSERT INTO Products
(
    ProductId, ProductName, Category,
    Price, Stock, IsActive
)
VALUES
(
    4, N'Banana', N'Fruit',
    40.50, 10, 1
);
GO


-- =============================================
-- 3. UPDATE
-- =============================================

-- Increase all prices by 10%
UPDATE Products
SET Price *= 1.10;


-- Change the price of Banana
UPDATE Products
SET Price = 50
WHERE ProductName = N'Banana';


-- Increase the stock of inactive products
UPDATE Products
SET Stock += 20
WHERE IsActive = 0;


-- Set the stock of a specific product to zero
UPDATE Products
SET Stock = 0
WHERE ProductId = 3;


-- Deactivate out-of-stock products
UPDATE Products
SET IsActive = 0
WHERE Stock = 0;


-- Activate products with nonzero stock
UPDATE Products
SET IsActive = 1
WHERE Stock <> 0;
GO


-- =============================================
-- 4. DELETE
-- =============================================

-- Delete inactive products
DELETE FROM Products
WHERE IsActive = 0;


-- Delete products with a price below 30
DELETE FROM Products
WHERE Price < 30;
GO


-- =============================================
-- 5. SELECT INTO
-- =============================================

-- Copy all columns and rows into a new table
SELECT *
INTO ProductsCopy
FROM Products;


-- Copy expensive products into a new table
SELECT *
INTO ExpensiveProducts
FROM Products
WHERE Price > 45;


-- Copy selected columns into a new table
SELECT ProductId, ProductName, Price
INTO ProductPrices
FROM Products;


-- Create an empty table using the source columns
SELECT *
INTO ProductsArchive
FROM Products
WHERE 0 = 1;
GO


-- =============================================
-- 6. INSERT INTO ... SELECT
-- =============================================

-- Copy selected products into an existing table
INSERT INTO ProductsArchive
SELECT *
FROM Products
WHERE Price < 49;


-- Delete all rows without deleting the table
DELETE FROM ProductsCopy;


-- Copy all products into the existing table
INSERT INTO ProductsCopy
SELECT *
FROM Products;
GO


-- =============================================
-- 7. Display Results
-- =============================================

SELECT * FROM Products;
SELECT * FROM ProductsCopy;
SELECT * FROM ExpensiveProducts;
SELECT * FROM ProductPrices;
SELECT * FROM ProductsArchive;