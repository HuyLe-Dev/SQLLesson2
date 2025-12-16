CREATE TABLE Departments (
  DepartmentID INT PRIMARY KEY,
  DepartmentName VARCHAR(50) NOT NULL
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    HireDate DATE NOT NULL,
    Salary DECIMAL(10, 2) NOT NULL,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments (DepartmentID)
);

INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(10, 'Sales'),
(20, 'Marketing'),
(30, 'Engineering'),
(40, 'Human Resources');

INSERT INTO Employees (FirstName, LastName, HireDate, Salary, DepartmentID) VALUES
('Alice', 'Smith', '2020-01-15', 75000.00, 10), 
('Bob', 'Johnson', '2019-03-22', 80000.00, 30), 
('Charlie', 'Brown', '2021-06-01', 60000.00, 10), 
('Diana', 'Prince', '2018-11-01', 95000.00, 20), 
('Eve', 'Adams', '2022-02-28', 55000.00, 40), 
('Frank', 'Miller', '2020-09-10', 82000.00, 30), 
('Grace', 'Taylor', '2019-07-05', 70000.00, 10), 
('Henry', 'Wilson', '2023-01-01', 62000.00, 40), 
('Ivy', 'Moore', '2018-04-12', 90000.00, 20), 
('Jack', 'Davis', '2021-10-20', 78000.00, 30); 

SELECT * FROM Departments;
SELECT * FROM Employees;

--1 Tim nhan vien la Engineering
SELECT * 
FROM Employees 
INNER JOIN Departments
ON Employees.DepartmentID = Departments.DepartmentID
WHERE Departments.DepartmentName = "Engineering";

--2 Cap nhat luong Alice Smith

UPDATE Employees
SET Salary = 85000.00
WHERE FirstName = 'Alice' AND LastName = 'Smith';

SELECT * FROM Employees WHERE FirstName = 'Alice' AND LastName = 'Smith';

--3 Xoa nhan vien co luong thap hon 65000

DELETE FROM Employees
WHERE Salary < 65000.00;

-- Kiểm tra lại bảng Employees sau khi xóa
SELECT * FROM Employees;

