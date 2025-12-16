-- 1. Tạo bảng Customers
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName NVARCHAR(100),
    Email NVARCHAR(100),
    Phone NVARCHAR(15)
);

-- 2. Tạo bảng Orders
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATE,
    CustomerID INT,
    -- Tạo khóa ngoại liên kết với bảng Customers
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 3. Tạo bảng OrderDetails
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10, 2),
    -- Tạo khóa ngoại liên kết với bảng Orders
    CONSTRAINT FK_Details_Orders FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

INSERT INTO Customers (CustomerName, Email, Phone) VALUES
('Nguyen Van A', 'vana@example.com', '0901234567'),
('Tran Thi B', 'thib@example.com', '0912345678');

-- Chèn 3 đơn hàng
INSERT INTO Orders (OrderDate, CustomerID) VALUES
('2023-11-01', 1),
('2023-11-05', 1),
('2023-11-10', 2);

-- Chèn 5 chi tiết đơn hàng
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, UnitPrice) VALUES
(1, 101, 2, 500.00),
(1, 102, 1, 200.00),
(2, 103, 5, 50.00), 
(3, 101, 1, 500.00),
(3, 104, 3, 100.00);

-- Cập nhật số điện thoại của một khách hàng cụ thể trong bảng Customers.
UPDATE Customers
SET Phone = "0123456789"
WHERE CustomerID = 1;

-- Viết truy vấn để lấy danh sách tất cả khách hàng cùng với tổng số đơn hàng mà họ đã đặt.
SELECT 
    C.CustomerID,
    C.CustomerName,
    COUNT(O.OrderID) AS TotalOrders
FROM Customers C
LEFT JOIN Orders O ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.CustomerName;

SELECT 
    OD.OrderID,
    OD.ProductID,
    OD.Quantity,
    OD.UnitPrice,
    (OD.Quantity * OD.UnitPrice) AS LineTotal 
FROM OrderDetails OD
ORDER BY OD.OrderID;