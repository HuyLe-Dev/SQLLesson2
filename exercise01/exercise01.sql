CREATE DATABASE CompanyDB;

USE CompanyDB;

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    HireDate DATE,
    Salary FLOAT 
);

-- Thêm trường Department vào bảng Employees
ALTER TABLE Employees 
ADD Department VARCHAR(50);

-- Chỉnh sửa kiểu dữ liệu của trường Salary thành decimal(10, 2)
ALTER TABLE Employees 
MODIFY Salary DECIMAL(10, 2);