IF DB_ID('FashionDB') IS NULL
    CREATE DATABASE FashionDB;
GO

USE FashionDB;
GO



-- Eski tabloları silelim
IF OBJECT_ID('OrderItem', 'U') IS NOT NULL DROP TABLE OrderItem;
IF OBJECT_ID('[Order]', 'U') IS NOT NULL DROP TABLE [Order];
IF OBJECT_ID('Product', 'U') IS NOT NULL DROP TABLE Product;
IF OBJECT_ID('Category', 'U') IS NOT NULL DROP TABLE Category;
IF OBJECT_ID('Customer', 'U') IS NOT NULL DROP TABLE Customer;
IF OBJECT_ID('Employee', 'U') IS NOT NULL DROP TABLE Employee;
GO

-- Category tablosunu oluşturalım
CREATE TABLE Category (
    CategoryID INT PRIMARY KEY IDENTITY(1,1),
    CategoryName NVARCHAR(100) UNIQUE NOT NULL,
    ParentCategoryID INT NULL,
    FOREIGN KEY (ParentCategoryID) REFERENCES Category(CategoryID)
);

-- Ana kategoriler ParentCategoryID NULL olacak şekilde eklenir
INSERT INTO Category (CategoryName, ParentCategoryID) VALUES
('Accessories', NULL),
('Bags', NULL),
('Clothing', NULL),
('Shoes', NULL);

-- Ana kategorilerin ID'lerini kullanarak alt kategoriler eklenir
-- Örneğin Accessories = 1, Bags = 2, Clothing = 3, Shoes = 4
INSERT INTO Category (CategoryName, ParentCategoryID) VALUES
('Hats', 1),
('Shoulder Bags', 2),
('Tote Bags', 2),
('Outerwear', 3),
('Shirts', 3),
('Skirts', 3),
('Sweaters', 3),
('Boots', 4),
('Loafers', 4),
('Heels', 4);

-- Product tablosu
CREATE TABLE Product (
    ProductID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100),
    Description NVARCHAR(255),
    Price DECIMAL(10,2),
    Stock INT,
    CategoryID INT,
    Gender NVARCHAR(10),
    FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
);

-- Customer tablosu
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) UNIQUE NOT NULL,
    Phone NVARCHAR(20) NULL,
    Address NVARCHAR(300) NULL
);

-- Order tablosu
CREATE TABLE [Order] (
    OrderID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT NOT NULL,
    OrderDate DATETIME DEFAULT GETDATE(),
    TotalAmount DECIMAL(10,2) DEFAULT 0,
    CONSTRAINT FK_Order_Customer FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

-- OrderItem tablosu
CREATE TABLE OrderItem (
    OrderItemID INT PRIMARY KEY IDENTITY(1,1),
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_OrderItem_Order FOREIGN KEY (OrderID) REFERENCES [Order](OrderID),
    CONSTRAINT FK_OrderItem_Product FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

-- Employee tablosu
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY IDENTITY(1,1),
    FullName NVARCHAR(100) NOT NULL,
    UserName NVARCHAR(50) UNIQUE NOT NULL,
    Password NVARCHAR(100) NOT NULL,
    Salary DECIMAL(10,2) NOT NULL,
    AnnualLeaveDays INT NOT NULL
);

-- Ürünleri ekleyelim
INSERT INTO Product (Name, Description, Price, Stock, CategoryID, Gender) VALUES
('Re-Edition 2005 Nylon Bag', 'Iconic nylon shoulder bag', 1900.00, 20, 5, 'Women'),
('Galleria Saffiano Bag', 'Elegant leather handbag', 3200.00, 10, 6, 'Women'),
('Brushed Leather Loafers', 'Formal black loafers', 950.00, 15, 9, 'Men'),
('Cotton Poplin Shirt', 'White classic shirt', 780.00, 30, 10, 'Men'),
('Embroidered Silk Skirt', 'Silk skirt with embroidery details', 2100.00, 5, 11, 'Women'),
('Leather Combat Boots', 'Chunky sole boots', 1350.00, 8, 8, 'Women'),
('Wool Coat with Belt', 'Double-breasted wool coat', 2700.00, 6, 7, 'Women'),
('Prada Re-Nylon Bucket Hat', 'Black bucket hat', 420.00, 25, 5, 'Unisex'),
('Cashmere Sweater', 'Beige crewneck sweater', 1450.00, 12, 12, 'Men'),
('Patent Leather Pumps', 'Classic black heels', 1100.00, 10, 14, 'Women');

-- Müşterileri ekleyelim
INSERT INTO Customer (FullName, Email, Phone)
VALUES 
('Zeynep Kaya', 'zeynep.kaya@example.com', '+90 532 123 4567'),
('Mert Yılmaz', 'mert.yilmaz@example.com', '+90 530 987 6543'),
('Elif Demir', 'elif.demir@example.com', '+90 531 222 3344'),
('Ahmet Can', 'ahmet.can@example.com', '+90 505 111 2233'),
('Selin Aydın', 'selin.aydin@example.com', '+90 545 678 9090'),
('Burak Koç', 'burak.koc@example.com', '+90 534 321 1234'),
('Nazlı Şahin', 'nazli.sahin@example.com', '+90 536 456 7890'),
('Emre Yıldız', 'emre.yildiz@example.com', '+90 538 987 6543'),
('Ceren Öztürk', 'ceren.ozturk@example.com', '+90 539 555 6677'),
('Kerem Aksoy', 'kerem.aksoy@example.com', '+90 544 888 9990');

-- Çalışanları ekleyelim
INSERT INTO Employee (FullName, UserName, Password, Salary, AnnualLeaveDays)
VALUES 
('Melis Yalçın', 'melis.yalcin', 'melis123', 35000.00, 20),
('Tolga Aslan', 'tolga.aslan', 'tolga456', 38000.00, 18),
('Ezgi Karaca', 'ezgi.karaca', 'ezgi789', 42000.00, 22),
('Caner Güneş', 'caner.gunes', 'caner321', 40000.00, 15),
('Büşra Sarı', 'busra.sari', 'busra654', 36000.00, 20),
('Hakan Soylu', 'hakan.soylu', 'hakan987', 39000.00, 19),
('Deniz Altın', 'deniz.altin', 'deniz258', 41000.00, 21),
('Sena Çelik', 'sena.celik', 'sena753', 37000.00, 17),
('Berat Yıldız', 'berat.yildiz', 'berat159', 43000.00, 25),
('Aslı Güner', 'asli.guner', 'asli951', 36000.00, 20);

-- Siparişleri ekleyelim
INSERT INTO [Order] (CustomerID, TotalAmount)
VALUES 
(1, 8500.00),
(2, 4500.00),
(3, 12700.00),
(4, 6500.00),
(5, 9200.00),
(6, 3800.00),
(7, 10100.00),
(8, 7300.00),
(9, 5900.00),
(10, 8200.00);

-- Sipariş kalemleri
INSERT INTO OrderItem (OrderID, ProductID, Quantity, UnitPrice)
VALUES 
(1, 2, 1, 3200.00),
(1, 5, 2, 2100.00),
(2, 1, 1, 1900.00),
(3, 3, 2, 950.00),
(3, 4, 1, 780.00),
(4, 6, 1, 1350.00),
(5, 7, 2, 2700.00),
(6, 8, 1, 420.00),
(7, 9, 2, 1450.00),
(8, 10, 1, 1100.00),
(9, 2, 1, 3200.00),
(10, 1, 1, 1900.00);

-- Kategorileri kontrol edelim
SELECT * FROM Category ORDER BY CategoryID;

-- CustomerOrderSummary view'ını oluşturalım
IF OBJECT_ID('CustomerOrderSummary', 'V') IS NOT NULL
    DROP VIEW CustomerOrderSummary;
GO

CREATE VIEW CustomerOrderSummary AS
SELECT 
    c.CustomerID,
    c.FullName,
    COUNT(o.OrderID) AS TotalOrders,
    ISNULL(SUM(o.TotalAmount), 0) AS TotalSpent
FROM 
    Customer c
LEFT JOIN 
    [Order] o ON c.CustomerID = o.CustomerID
GROUP BY 
    c.CustomerID, c.FullName;
GO

SELECT * FROM CustomerOrderSummary;





-- Stored Procedure: Belirli müşterinin toplam harcamasını getir
IF OBJECT_ID('GetCustomerTotalSpent', 'P') IS NOT NULL
    DROP PROCEDURE GetCustomerTotalSpent;
GO

CREATE PROCEDURE GetCustomerTotalSpent
    @CustomerID INT
AS
BEGIN
    SELECT 
        c.CustomerID,
        c.FullName,
        ISNULL(SUM(o.TotalAmount), 0) AS TotalSpent
    FROM Customer c
    LEFT JOIN [Order] o ON c.CustomerID = o.CustomerID
    WHERE c.CustomerID = @CustomerID
    GROUP BY c.CustomerID, c.FullName;
END
GO

EXEC GetCustomerTotalSpent @CustomerID = 1;



-- Eğer varsa eski trigger'ı silelim
IF OBJECT_ID('trg_UpdateOrderTotal', 'TR') IS NOT NULL
    DROP TRIGGER trg_UpdateOrderTotal;
GO

CREATE TRIGGER trg_UpdateOrderTotal
ON OrderItem
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    -- Güncelleme yapacağımız için SET NOCOUNT ON iyi pratiktir
    SET NOCOUNT ON;

    -- TotalAmount güncellemesi için hesaplama
    UPDATE o
    SET TotalAmount = ISNULL(oi.TotalPrice, 0)
    FROM [Order] o
    INNER JOIN (
        SELECT OrderID, SUM(Quantity * UnitPrice) AS TotalPrice
        FROM OrderItem
        GROUP BY OrderID
    ) oi ON o.OrderID = oi.OrderID
    WHERE o.OrderID IN (
        SELECT DISTINCT OrderID FROM inserted
        UNION
        SELECT DISTINCT OrderID FROM deleted
    );
END;
GO

-- Önce TotalAmount sıfır mı bak
SELECT TotalAmount FROM [Order] WHERE OrderID = 1;

-- Sonra yeni ürün ekle
INSERT INTO OrderItem (OrderID, ProductID, Quantity, UnitPrice)
VALUES (1, 5, 3, 300);

-- Şimdi tekrar TotalAmount kontrol et
SELECT TotalAmount FROM [Order] WHERE OrderID = 1;


-- 1. VERİ EKLEME (Yeni bir müşteri ve sipariş oluşturuyoruz)
INSERT INTO Customer (FullName, Email, Phone) 
VALUES ('Test Kullanıcı', 'test@example.com', '+90 532 123 4567');

-- 2. VERİ GÜNCELLEME (Bir ürünün fiyatını güncelliyoruz)
UPDATE Product 
SET Price = Price + 100 
WHERE Name = 'T-Shirt';

-- 3. VERİ SİLME (Az önce eklenen test müşterisini siliyoruz)
DELETE FROM Customer 
WHERE Email = 'test@example.com';


IF OBJECT_ID('Top5OrderedProducts', 'V') IS NOT NULL
    DROP VIEW Top5OrderedProducts;
GO

CREATE VIEW Top5OrderedProducts AS
SELECT 
    p.ProductID,
    p.Name AS ProductName,
    SUM(oi.Quantity) AS TotalOrdered
FROM 
    Product p
INNER JOIN 
    OrderItem oi ON p.ProductID = oi.ProductID
GROUP BY 
    p.ProductID, p.Name
ORDER BY 
    TotalOrdered DESC
OFFSET 0 ROWS FETCH NEXT 5 ROWS ONLY;
GO

-- Kullanım:
SELECT * FROM Top5OrderedProducts;



-- Mevcut yıl içinde kullanılmış izin verileri EmployeeLeave tablosu ile takip edilmeli
-- Ancak basitlik için sadece kullanılmadığı varsayılıyor

IF OBJECT_ID('GetEmployeeLeaveStatus', 'P') IS NOT NULL
    DROP PROCEDURE GetEmployeeLeaveStatus;
GO

CREATE PROCEDURE GetEmployeeLeaveStatus
    @EmployeeID INT
AS
BEGIN
    SELECT 
        EmployeeID,
        FullName,
        AnnualLeaveDays AS RemainingLeaveDays
    FROM 
        Employee
    WHERE 
        EmployeeID = @EmployeeID;
END;
GO

-- Kullanım:
EXEC GetEmployeeLeaveStatus @EmployeeID = 1;

IF OBJECT_ID('trg_LowStockAlert', 'TR') IS NOT NULL
    DROP TRIGGER trg_LowStockAlert;
GO

CREATE TRIGGER trg_LowStockAlert
ON Product
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted
        WHERE Stock < 5
    )
    BEGIN
        PRINT '⚠️ Uyarı: Bazı ürünlerin stoğu kritik seviyeye düştü!';
    END
END;
GO

-- Test için:
UPDATE Product SET Stock = 4 WHERE ProductID = 1;








SELECT DB_NAME() AS CurrentDatabase;


