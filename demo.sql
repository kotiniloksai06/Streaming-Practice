/*===========================================================
    SQL MONITOR DEMO SETUP
    Database  : FileStreamingDB
    Table      : Sales
===========================================================*/


/*-----------------------------------------------------------
1. Create Database (if it does not exist)
-----------------------------------------------------------*/
IF DB_ID('FileStreamingDB') IS NULL
BEGIN
    CREATE DATABASE FileStreamingDB;
END
GO


/*-----------------------------------------------------------
2. Switch to the Database
-----------------------------------------------------------*/
USE FileStreamingDB;
GO


/*-----------------------------------------------------------
3. Delete Existing Sales Table (optional)
   Uncomment if you want a fresh start
-----------------------------------------------------------*/
IF OBJECT_ID('dbo.Sales', 'U') IS NOT NULL
    DROP TABLE dbo.Sales;
GO


/*-----------------------------------------------------------
4. Create Sales Table
-----------------------------------------------------------*/
CREATE TABLE dbo.Sales
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Quantity INT,
    Price DECIMAL(10,2),
    SaleDate DATETIME
);
GO


/*-----------------------------------------------------------
5. Insert Sample Records
-----------------------------------------------------------*/
INSERT INTO dbo.Sales
(ProductName, Category, Quantity, Price, SaleDate)
VALUES
('Laptop',     'Electronics', 2, 75000, GETDATE()),
('Mouse',      'Accessories', 5, 799,   GETDATE()),
('Keyboard',   'Accessories', 3, 1499,  GETDATE()),
('Monitor',    'Electronics', 1, 12500, GETDATE()),
('Headphones', 'Audio',       4, 2999,  GETDATE());
GO


/*-----------------------------------------------------------
6. View Current Data
-----------------------------------------------------------*/
SELECT *
FROM dbo.Sales
ORDER BY Id;
GO


/*===========================================================
    TEST INSERT OPERATION
    Your Python monitor should print [INSERT]
===========================================================*/
INSERT INTO dbo.Sales
(ProductName, Category, Quantity, Price, SaleDate)
VALUES
('Tablet', 'Electronics', 2, 35000, GETDATE());
GO


/*===========================================================
    TEST UPDATE OPERATION
    Your Python monitor should print [UPDATE]
===========================================================*/
UPDATE dbo.Sales
SET Price = 80000
WHERE Id = 1;
GO


/*===========================================================
    TEST DELETE OPERATION
    Your Python monitor should print [DELETE]
===========================================================*/
DELETE FROM dbo.Sales
WHERE Id = 2;
GO


/*-----------------------------------------------------------
View Final Table State
-----------------------------------------------------------*/
SELECT *
FROM dbo.Sales
ORDER BY Id;
GO