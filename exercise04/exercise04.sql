CREATE TABLE Orders (
  OrderID INT PRIMARY KEY,
  OrderDate DATE NOT NULL,
  CustomerID INT NOT NULL,
  TotalAmount DECIMAL(10, 2) NOT NULL,
  
  -- Định nghĩa FOREIGN KEY và CHECK ở cấp độ bảng để rõ ràng và có thể đặt tên
  CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
  CONSTRAINT CK_TotalAmount_Positive CHECK (TotalAmount >= 0)
);