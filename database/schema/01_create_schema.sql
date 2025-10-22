--=============================================================================
-- OrderManagment Database - Complete Schema
-- Project: High-Availability SQL Server Infrastructure
-- Author: [Jakub Kubalski]
-- Date: 2025-10-22
-- Description: E-commerce order management system
USE master;
GO

--Tworze baze danych
CREATE Database OrderManagment_PROD
ON PRIMARY
(
    NAME = 'OrderManagement_Data',
    FILENAME = 'D:\SQLData\OrderManagment_Data.mdf',
    SIZE = 1024MB,
    FILEGROWTH = 256MB
)
LOG ON
(
    NAME = 'OrderManagement_Log',
    FILENAME = 'D:\SQLLogs\OrderManagement_Log.ldf'
    SIZE = 512MB,
    FILEGROWTH = 128MB
);
GO

--Ustawienia bazy

ALTER Database OrderManagment_PROD SET RECOVERY FULL;

USE OrderManagment_PROD;
GO

--Tworze tabele klienci
CREATE TABLE dbo.Customers
(
    CustomerIID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerCode NVARCHAR(50) UNIQUE NOT NULL,
    FirstName NVARCHAR(100) NOT NULL,
    LastName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(255) UNIQUE NOT NULL,
    Phone NVARCHAR(20),
    CustomerSegment NVARCHAR(20) DEFAULT 'Regular',
    TotalSpent DECIMAL(12,2) DEFAULT 0.00,
    IActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT SYSDATETIME()
);

CREATE INDEX IX_Customers_Segment
ON dbo.Customers(CustomerSegment);

--Tworze tabele klienci
CREATE TABLE dbo.Customers
(
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerCode NVARCHAR(50) UNIQUE NOT NULL,
    FirstName NVARCHAR(100) NOT NULL,
    LastName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(255) UNIQUE NOT NULL,
    Phone NVARCHAR(20),
    CustomerSegment NVARCHAR(20) DEFAULT 'Regular',
    TotalSpent DECIMAL(12,2) DEFAULT 0.00,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT SYSDATETIME()
);

CREATE INDEX IX_Customers_Segment ON dbo.Customers(CustomerSegment);
GO

--Tworze tabele produkty
CREATE TABLE dbo.Products
(
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductCode NVARCHAR(50) UNIQUE NOT NULL,
    ProductName NVARCHAR(200) NOT NULL,
    Category NVARCHAR(100) NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
    CostPrice DECIMAL(10,2) NOT NULL CHECK (CostPrice >= 0),
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT SYSDATETIME()
);

CREATE INDEX IX_Products_Category ON dbo.Products(Category);
GO

--Tworze tabele zamowienia
CREATE TABLE dbo.Orders
(
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    OrderNumber NVARCHAR(50) UNIQUE NOT NULL,
    CustomerID INT FOREIGN KEY REFERENCES dbo.Customers(CustomerID),
    OrderDate DATETIME2 DEFAULT SYSDATETIME(),
    OrderStatus NVARCHAR(50) DEFAULT 'Pending',
    TotalAmount DECIMAL(12,2) NOT NULL,
    CreatedDate DATETIME2 DEFAULT SYSDATETIME()
);

CREATE INDEX IX_Orders_CustomerID ON dbo.Orders(CustomerID);
CREATE INDEX IX_Orders_OrderDate ON dbo.Orders(OrderDate DESC);
GO

-- Tworze tabele szczegoly_zamowienia
CREATE TABLE dbo.OrderDetails
(
    OrderDetailID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT FOREIGN KEY REFERENCES dbo.Orders(OrderID),
    ProductID INT FOREIGN KEY REFERENCES dbo.Products(ProductID),
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL,
    LineTotal AS (Quantity * UnitPrice) PERSISTED
);

CREATE INDEX IX_OrderDetails_OrderID ON dbo.OrderDetails(OrderID);
GO
PRINT 'Database schema created successfully!';
GO