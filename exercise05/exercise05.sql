CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName NVARCHAR(100),
    Category NVARCHAR(50),
    Price DECIMAL(10, 2),
    StockQuantity INT
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATE,
    ProductID INT,
    Quantity INT,
    TotalAmount DECIMAL(10, 2),
    CONSTRAINT fk_order_product FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Products (ProductName, Category, Price, StockQuantity) VALUES 
('Laptop Dell XPS', 'Electronics', 1500.00, 10),
('Chuột Logitech', 'Accessories', 20.00, 100),
('Bàn phím cơ', 'Accessories', 50.00, 50);

INSERT INTO Orders (OrderDate, ProductID, Quantity, TotalAmount) VALUES 
('2023-10-01', 1, 2, 0),
('2023-10-02', 2, 5, 0);
--cap nhat gia
UPDATE Products
SET Price = 2000.00
WHERE ProductID = 1;
--Tinh tien hoa don
UPDATE Orders O
INNER JOIN Products P 
ON O.ProductID = P.ProductID
SET O.TotalAmount = O.Quantity * P.Price;

--Lấy danh sách tất cả sản phẩm và số lượng còn lại trong kho
SELECT 
    ProductID, 
    ProductName, 
    StockQuantity 
FROM Products;

--Lấy thông tin về tất cả các đơn hàng

SELECT 
    O.OrderID,
    O.OrderDate,
    P.ProductName, 
    O.Quantity,
    O.TotalAmount  
FROM Orders O
JOIN Products P ON O.ProductID = P.ProductID;