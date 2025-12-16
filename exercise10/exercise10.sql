USE EcommerceDB;

-- 1. Users: Unique Username & Email
ALTER TABLE Users ADD CONSTRAINT uc_users_username UNIQUE (Username);
ALTER TABLE Users ADD CONSTRAINT uc_users_email UNIQUE (Email);

-- 2. Products: Not Null (Nếu lúc tạo bảng chưa có, lệnh này sẽ thêm vào)
ALTER TABLE Products MODIFY COLUMN ProductName VARCHAR(100) NOT NULL;
ALTER TABLE Products MODIFY COLUMN Price DECIMAL(10, 2) NOT NULL;
ALTER TABLE Products MODIFY COLUMN Stock INT NOT NULL;

-- 3. Orders: TotalAmount >= 0
ALTER TABLE Orders ADD CONSTRAINT chk_orders_totalamount CHECK (TotalAmount >= 0);

-- 4. OrderDetails: Quantity & Price >= 0
ALTER TABLE OrderDetails ADD CONSTRAINT chk_orderdetails_quantity CHECK (Quantity >= 0);
ALTER TABLE OrderDetails ADD CONSTRAINT chk_orderdetails_price CHECK (PriceAtOrder >= 0);

-- 5. Reviews: Rating 1-5
ALTER TABLE Reviews ADD CONSTRAINT chk_reviews_rating CHECK (Rating >= 1 AND Rating <= 5);