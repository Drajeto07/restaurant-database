/* ============================================================
   ShopDB - schema + seed data (Microsoft SQL Server / T-SQL)
   ------------------------------------------------------------
   Recreates the database used by the WinForms application in
   src/SubwayManagementSystem/WindowsFormsApp4.

   Run in SQL Server Management Studio (or sqlcmd) against your
   local SQL Server / LocalDB instance. Safe to re-run: existing
   objects are dropped first, in FK-safe order.
   ============================================================ */

IF DB_ID('ShopDB') IS NULL
BEGIN
    CREATE DATABASE ShopDB;
END
GO

USE ShopDB;
GO

-- Drop existing tables (children first) so the script can be re-run
IF OBJECT_ID('dbo.OrderDetails', 'U') IS NOT NULL DROP TABLE dbo.OrderDetails;
IF OBJECT_ID('dbo.Orders', 'U')       IS NOT NULL DROP TABLE dbo.Orders;
IF OBJECT_ID('dbo.Products', 'U')     IS NOT NULL DROP TABLE dbo.Products;
IF OBJECT_ID('dbo.Categories', 'U')   IS NOT NULL DROP TABLE dbo.Categories;
IF OBJECT_ID('dbo.Customers', 'U')    IS NOT NULL DROP TABLE dbo.Customers;
GO

/* ---------------- Tables ---------------- */

CREATE TABLE Customers (
    CustomerId INT PRIMARY KEY IDENTITY(1,1),
    FirstName  NVARCHAR(50) NOT NULL,
    LastName   NVARCHAR(50) NOT NULL,
    Email      NVARCHAR(100),
    Phone      NVARCHAR(20)
);

CREATE TABLE Categories (
    CategoryId   INT PRIMARY KEY IDENTITY(1,1),
    CategoryName NVARCHAR(50) NOT NULL
);

CREATE TABLE Products (
    ProductId   INT PRIMARY KEY IDENTITY(1,1),
    ProductName NVARCHAR(100) NOT NULL,
    Price       DECIMAL(10, 2) NOT NULL,
    CategoryId  INT,
    FOREIGN KEY (CategoryId) REFERENCES Categories(CategoryId)
);

CREATE TABLE Orders (
    OrderId     INT PRIMARY KEY IDENTITY(1,1),
    CustomerId  INT,
    OrderDate   DATETIME DEFAULT GETDATE(),
    TotalAmount DECIMAL(10, 2),
    Status      NVARCHAR(20),
    FOREIGN KEY (CustomerId) REFERENCES Customers(CustomerId)
);

CREATE TABLE OrderDetails (
    OrderDetailId INT PRIMARY KEY IDENTITY(1,1),
    OrderId       INT,
    ProductId     INT,
    Quantity      INT,
    UnitPrice     DECIMAL(10, 2),
    FOREIGN KEY (OrderId) REFERENCES Orders(OrderId),
    FOREIGN KEY (ProductId) REFERENCES Products(ProductId)
);
GO

/* ---------------- Seed data ---------------- */

INSERT INTO Customers (FirstName, LastName, Email, Phone) VALUES
(N'Петко',     N'Петров',     'petko@mail.com',   '0888000001'),
(N'Иван',      N'Иванов',     'ivan@mail.com',    '0888000002'),
(N'Мария',     N'Георгиева',  'maria@mail.com',   '0888000003'),
(N'Николай',   N'Димитров',   'nikolai@mail.com', '0888000004'),
(N'Елена',     N'Стоянова',   'elena@mail.com',   '0888000005');

INSERT INTO Categories (CategoryName) VALUES
(N'Сандвичи'), (N'Веган'), (N'Напитки'), (N'Десерти'), (N'Сосове');

INSERT INTO Products (ProductName, Price, CategoryId) VALUES
(N'Italian B.M.T.',    9.50, 1),
(N'Chicken Teriyaki',  8.90, 1),
(N'Veggie Delight',    7.50, 2),
(N'Coca-Cola 500ml',   3.00, 3),
(N'Chocolate Cookie',  2.20, 4);

INSERT INTO Orders (CustomerId, TotalAmount, Status) VALUES
(1, 12.50, N'Завършена'),
(2, 8.90,  N'В процес'),
(3, 15.00, N'Завършена'),
(4, 3.00,  N'Нова'),
(5, 2.20,  N'Завършена');

INSERT INTO OrderDetails (OrderId, ProductId, Quantity, UnitPrice) VALUES
(1, 1, 1, 9.50), (1, 4, 1, 3.00),
(2, 2, 1, 8.90),
(3, 3, 2, 7.50),
(5, 5, 1, 2.20);
GO
