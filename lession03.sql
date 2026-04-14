
CREATE DATABASE lession03;
USE lession03;
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL
);
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    -- Khóa chính: mã đơn hàng
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    -- Nếu không nhập → tự lấy ngày hiện tại
    TotalAmount DECIMAL(10,2) NOT NULL CHECK (TotalAmount >= 0),
    CustomerID INT NOT NULL,
    CONSTRAINT fk_customer FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);