CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(255),
    Category VARCHAR(255),
    Price DECIMAL(10, 2)
);

CREATE TABLE Sales (
    SaleID INT PRIMARY KEY AUTO_INCREMENT,
    SaleDate DATE,
    CustomerID INT, 
    TotalAmount DECIMAL(10, 2)
);

CREATE TABLE SalesDetails (
    SaleDetailID INT PRIMARY KEY AUTO_INCREMENT,
    SaleID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10, 2),
    -- Tạo khóa ngoại
    CONSTRAINT fk_sales FOREIGN KEY (SaleID) REFERENCES Sales(SaleID),
    CONSTRAINT fk_products FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Products (ProductName, Category, Price) VALUES
('Laptop Gaming', 'Electronics', 1500.00),
('Smartphone X', 'Electronics', 800.00),
('Áo Thun Cotton', 'Fashion', 20.00),
('Quần Jean', 'Fashion', 50.00),
('Bàn Ăn Gỗ', 'Furniture', 300.00);

-- Thêm Đơn hàng (Sales)
INSERT INTO Sales (SaleDate, CustomerID, TotalAmount) VALUES
(CURDATE(), 1, 2300.00),                 -- Đơn hôm nay
(DATE_SUB(CURDATE(), INTERVAL 5 DAY), 2, 70.00),  -- Đơn 5 ngày trước
(DATE_SUB(CURDATE(), INTERVAL 10 DAY), 1, 300.00); -- Đơn 10 ngày trước

-- Thêm Chi tiết đơn hàng (SalesDetails)
INSERT INTO SalesDetails (SaleID, ProductID, Quantity, UnitPrice) VALUES
(1, 1, 1, 1500.00), -- Đơn 1 mua Laptop
(1, 2, 1, 800.00),  -- Đơn 1 mua Phone
(2, 3, 1, 20.00),   -- Đơn 2 mua Áo
(2, 4, 1, 50.00),   -- Đơn 2 mua Quần
(3, 5, 1, 300.00);  -- Đơn 3 mua Bàn

-- Cau 1
SELECT 
    p.Category,
    SUM(sd.Quantity * sd.UnitPrice) AS TotalRevenue
FROM SalesDetails sd
JOIN Products p ON sd.ProductID = p.ProductID
JOIN Sales s ON sd.SaleID = s.SaleID
WHERE 
    -- MySQL dùng hàm QUARTER() và YEAR()
    QUARTER(s.SaleDate) = QUARTER(NOW()) 
    AND YEAR(s.SaleDate) = YEAR(NOW())
GROUP BY p.Category;

--CAU 2

SELECT 
    p.Category,
    SUM(sd.Quantity * sd.UnitPrice) AS TotalRevenue
FROM SalesDetails sd
JOIN Products p ON sd.ProductID = p.ProductID
JOIN Sales s ON sd.SaleID = s.SaleID
WHERE 
    QUARTER(s.SaleDate) = QUARTER(CURDATE())
    AND YEAR(s.SaleDate) = YEAR(CURDATE())
GROUP BY p.Category
ORDER BY TotalRevenue DESC -- Sắp xếp giảm dần (lớn nhất lên đầu)
LIMIT 1; -- Chỉ lấy 1 dòng đầu tiên