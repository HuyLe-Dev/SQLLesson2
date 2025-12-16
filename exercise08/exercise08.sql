-- Tạo bảng Products
CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(255),
    Category VARCHAR(255),
    Price DECIMAL(10, 2)
);

-- Tạo bảng Sales
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY AUTO_INCREMENT,
    SaleDate DATE,
    CustomerID INT,
    TotalAmount DECIMAL(10, 2)
);

-- Tạo bảng SalesDetails
CREATE TABLE SalesDetails (
    SaleDetailID INT PRIMARY KEY AUTO_INCREMENT,
    SaleID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10, 2),
    FOREIGN KEY (SaleID) REFERENCES Sales(SaleID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Products (ProductName, Category, Price) VALUES
('Laptop', 'Electronics', 1000.00),
('Phone', 'Electronics', 500.00),
('Chair', 'Furniture', 100.00);

-- Thêm đơn hàng cho NĂM NGOÁI (Previous Year)
-- Giả sử hôm nay là tháng 5/2024, code này sẽ tạo dữ liệu cho tháng 5/2023 và các tháng khác của 2023
INSERT INTO Sales (SaleDate, CustomerID, TotalAmount) VALUES
(DATE_SUB(CURDATE(), INTERVAL 1 YEAR), 1, 1500.00), -- Cùng ngày tháng này năm ngoái
(DATE_SUB(DATE_SUB(CURDATE(), INTERVAL 1 YEAR), INTERVAL 1 MONTH), 1, 500.00), -- Tháng trước của năm ngoái
(DATE_SUB(DATE_SUB(CURDATE(), INTERVAL 1 YEAR), INTERVAL 2 MONTH), 2, 200.00); -- 2 tháng trước của năm ngoái

-- Thêm chi tiết đơn hàng tương ứng
INSERT INTO SalesDetails (SaleID, ProductID, Quantity, UnitPrice) VALUES
(1, 1, 1, 1000.00), -- Đơn 1: 1 Laptop
(1, 2, 1, 500.00),  -- Đơn 1: 1 Phone
(2, 2, 1, 500.00),  -- Đơn 2: 1 Phone
(3, 3, 2, 100.00);  -- Đơn 3: 2 Chair


-- Cau 1
SELECT 
    MONTH(s.SaleDate) AS SaleMonth, -- Lấy tháng
    YEAR(s.SaleDate) AS SaleYear,   -- Lấy năm (để kiểm chứng)
    SUM(sd.Quantity * sd.UnitPrice) AS MonthlyRevenue -- Tổng doanh thu
FROM SalesDetails sd
JOIN Sales s ON sd.SaleID = s.SaleID
WHERE 
    -- Lọc dữ liệu: Năm của ngày bán = Năm hiện tại trừ đi 1
    YEAR(s.SaleDate) = YEAR(CURDATE()) - 1
GROUP BY 
    YEAR(s.SaleDate), MONTH(s.SaleDate)
ORDER BY 
    SaleMonth;

-- Cau 2
SELECT 
    MONTH(CURDATE()) AS CurrentMonth, -- Tháng hiện tại
    YEAR(CURDATE()) AS CurrentYear,   -- Năm hiện tại
    
    -- 1. Lấy doanh thu thực tế của tháng này NĂM NGOÁI
    SUM(sd.Quantity * sd.UnitPrice) AS Revenue_LastYear_SameMonth,
    
    -- 2. Dự báo: Giả sử mục tiêu tăng trưởng là 10% so với năm ngoái
    (SUM(sd.Quantity * sd.UnitPrice) * 1.10) AS Forecast_Revenue_CurrentMonth

FROM SalesDetails sd
JOIN Sales s ON sd.SaleID = s.SaleID
WHERE 
    -- Lọc lấy tháng này (Month) nhưng của năm ngoái (Year - 1)
    MONTH(s.SaleDate) = MONTH(CURDATE()) 
    AND YEAR(s.SaleDate) = YEAR(CURDATE()) - 1;