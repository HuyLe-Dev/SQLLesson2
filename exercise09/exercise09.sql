CREATE TABLE Users (
    UserID INT AUTO_INCREMENT PRIMARY KEY,
    Username VARCHAR(50) NOT NULL,
    PasswordHash VARCHAR(255) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Bảng 2: Products (Sản phẩm) - Không phụ thuộc bảng nào
CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Description TEXT,
    Price DECIMAL(10, 2) NOT NULL,
    Stock INT NOT NULL
);

-- Bảng 3: Orders (Đơn hàng) - Phụ thuộc vào Users
CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT,
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    TotalAmount DECIMAL(10, 2) NOT NULL,
    -- Khóa ngoại trỏ tới bảng Users
    CONSTRAINT FK_Orders_Users FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

-- Bảng 4: OrderDetails (Chi tiết đơn hàng) - Phụ thuộc vào Orders và Products
CREATE TABLE OrderDetails (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT NOT NULL,
    PriceAtOrder DECIMAL(10, 2) NOT NULL, -- Giá tại thời điểm mua
    -- Khóa ngoại
    CONSTRAINT FK_OrderDetails_Orders FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    CONSTRAINT FK_OrderDetails_Products FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Bảng 5: Reviews (Đánh giá) - Phụ thuộc vào Users và Products
CREATE TABLE Reviews (
    ReviewID INT AUTO_INCREMENT PRIMARY KEY,
    ProductID INT,
    UserID INT,
    Rating INT,
    ReviewText TEXT,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    -- Khóa ngoại
    CONSTRAINT FK_Reviews_Products FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    CONSTRAINT FK_Reviews_Users FOREIGN KEY (UserID) REFERENCES Users(UserID),
    -- Ràng buộc kiểm tra (Rating chỉ từ 1 đến 5) 
    CONSTRAINT CHK_Rating CHECK (Rating >= 1 AND Rating <= 5)
);

-- =============================================
-- THÊM DỮ LIỆU MẪU
-- =============================================

-- Thêm Users
INSERT INTO Users (Username, PasswordHash, Email) VALUES 
('nguyenvana', 'hash123', 'a@example.com'),
('tranthib', 'hash456', 'b@example.com');

-- Thêm Products
INSERT INTO Products (ProductName, Price, Stock) VALUES 
('iPhone 15', 20000000, 10),
('Samsung S24', 18000000, 15),
('Tai nghe Sony', 2000000, 50);

-- Thêm Orders
INSERT INTO Orders (UserID, TotalAmount) VALUES 
(1, 22000000);

-- Thêm OrderDetails (Khách 1 mua iPhone và Tai nghe)
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, PriceAtOrder) VALUES 
(1, 1, 1, 20000000),
(1, 3, 1, 2000000);

-- Thêm Reviews
INSERT INTO Reviews (ProductID, UserID, Rating, ReviewText) VALUES 
(1, 1, 5, 'Điện thoại rất xịn, dùng mượt!');