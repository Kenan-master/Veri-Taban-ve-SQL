CREATE DATABASE NovaStoreDB;
GO

USE NovaStoreDB;
GO

CREATE TABLE Categories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL
);

CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2),
    Stock INT DEFAULT 0,
    CategoryID INT FOREIGN KEY REFERENCES Categories(CategoryID)
);

CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(50),
    City VARCHAR(20),
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT FOREIGN KEY REFERENCES Customers(CustomerID),
    OrderDate DATETIME DEFAULT GETDATE(),
    TotalAmount DECIMAL(10,2)
);

CREATE TABLE OrderDetails (
    DetailID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT FOREIGN KEY REFERENCES Orders(OrderID),
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID),
    Quantity INT
);
GO


INSERT INTO Categories (CategoryName) VALUES
('Elektronik'),
('Giyim'),
('Kitap'),
('Kozmetik'),
('Ev ve Yaşam');


INSERT INTO Products (ProductName, Price, Stock, CategoryID) VALUES
('Kablosuz Kulaklık', 1250.00, 35, 1),
('Akıllı Saat', 2899.90, 12, 1),
('Powerbank 20000 mAh', 649.00, 8, 1),
('Erkek Kot Pantolon', 799.90, 45, 2),
('Kadın Triko Kazak', 549.50, 18, 2),
('Spor Ayakkabı', 1599.00, 25, 2),
('Suç ve Ceza', 145.00, 60, 3),
('Sefiller', 189.90, 15, 3),
('Atomik Alışkanlıklar', 175.00, 40, 3),
('Nemlendirici Krem', 289.90, 22, 4),
('Parfüm 50 ml', 1190.00, 9, 4),
('Dekoratif Yastık', 129.90, 70, 5),
('Elektrikli Kettle', 459.00, 14, 5);


INSERT INTO Customers (FullName, City, Email) VALUES
('Ahmet Yılmaz', 'İstanbul', 'ahmet.yilmaz@mail.com'),
('Elif Demir', 'Ankara', 'elif.demir@mail.com'),
('Mehmet Kaya', 'İzmir', 'mehmet.kaya@mail.com'),
('Zeynep Arslan', 'İstanbul', 'zeynep.arslan@mail.com'),
('Can Öztürk', 'Bursa', 'can.ozturk@mail.com'),
('Ayşe Çelik', 'Antalya', 'ayse.celik@mail.com');


INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, '2026-01-12 10:24:00', 1540.00),
(2, '2026-02-03 15:41:00', 1349.40),
(3, '2026-02-21 09:12:00', 2899.90),
(1, '2026-03-15 20:05:00', 848.70),
(4, '2026-04-08 13:30:00', 1769.80),
(5, '2026-05-19 18:47:00', 1774.00),
(2, '2026-06-27 11:09:00', 1487.90),
(6, '2026-08-02 16:22:00', 2759.80),
(4, '2026-10-14 21:15:00', 1244.00),
(3, '2026-11-23 12:58:00', 639.90);

INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES
(1, 1, 1),
(1, 7, 2),
(2, 4, 1),
(2, 5, 1),
(3, 2, 1),
(4, 12, 3),
(4, 13, 1),
(5, 11, 1),
(5, 10, 2),
(6, 6, 1),
(6, 9, 1),
(7, 3, 2),
(7, 8, 1),
(8, 1, 2),
(8, 12, 2),
(9, 5, 2),
(9, 7, 1),
(10, 10, 1),
(10, 9, 2);
GO


SELECT ProductName, Stock
FROM Products
WHERE Stock < 20
ORDER BY Stock DESC;


SELECT c.FullName, c.City, o.OrderDate, o.TotalAmount
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
ORDER BY o.OrderDate;


SELECT p.ProductName, p.Price, cat.CategoryName
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
JOIN Categories cat ON p.CategoryID = cat.CategoryID
WHERE c.FullName = 'Ahmet Yılmaz'
ORDER BY o.OrderDate;


SELECT cat.CategoryName, COUNT(p.ProductID) AS UrunSayisi
FROM Categories cat
LEFT JOIN Products p ON cat.CategoryID = p.CategoryID
GROUP BY cat.CategoryID, cat.CategoryName
ORDER BY cat.CategoryID;


SELECT c.FullName, SUM(o.TotalAmount) AS ToplamCiro
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.FullName
ORDER BY ToplamCiro DESC;


SELECT OrderID, OrderDate, DATEDIFF(DAY, OrderDate, GETDATE()) AS GecenGun
FROM Orders
ORDER BY OrderDate;
GO


CREATE VIEW vw_SiparisOzet AS
SELECT c.FullName AS MusteriAdi, o.OrderDate AS SiparisTarihi, p.ProductName AS UrunAdi, od.Quantity AS Adet
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID;
GO

SELECT * FROM vw_SiparisOzet
ORDER BY SiparisTarihi;


BACKUP DATABASE NovaStoreDB
TO DISK = 'C:\Yedek\NovaStoreDB.bak';
GO
