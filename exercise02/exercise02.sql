CREATE TABLE Products (
  ProductID INT PRIMARY KEY AUTO_INCREMENT,
  ProductName VARCHAR(50) NOT NULL,        
  Category VARCHAR(50),
  Price DECIMAL(10, 2) NOT NULL,           
  StockQuantity INT NOT NULL               
);

INSERT INTO Products(ProductName, Category, Price, StockQuantity)
VALUES
('Milk', 'Dairy', 2.50, 100),       
('Eggs', 'Dairy', 3.00, 200),       
('Beef', 'Meat', 15.75, 50);        