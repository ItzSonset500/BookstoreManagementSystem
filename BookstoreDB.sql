-- =======================================================
-- SCRIPT TẠO DATABASE VÀ CÁC BẢNG (SSMS) - BẢN DRAFT
-- =======================================================

-- 1. Tạo Database
CREATE DATABASE BookstoreDB;
GO

USE BookstoreDB;
GO

-- 2. Tạo bảng Người dùng (để Login)
CREATE TABLE tbl_Users (
    Username VARCHAR(50) PRIMARY KEY,
    PasswordHash VARCHAR(255) NOT NULL, -- Dùng SHA-256 hoặc chuỗi thô (Draft có thể chuỗi thô trước)
    FullName NVARCHAR(100) NOT NULL,
    RoleID VARCHAR(20) NOT NULL -- 'Admin' hoặc 'Staff'
);
GO

-- 3. Tạo bảng Sách
CREATE TABLE tbl_Books (
    BookID VARCHAR(20) PRIMARY KEY,
    Title NVARCHAR(200) NOT NULL,
    Author NVARCHAR(150),
    Price DECIMAL(18,2) NOT NULL,
    StockQuantity INT DEFAULT 0,
    Status BIT DEFAULT 1 -- 1: Đang bán, 0: Ngừng bán
);
GO

-- 4. Tạo bảng Khách hàng
CREATE TABLE tbl_Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NULL,
    RewardPoints INT DEFAULT 0
);
GO

-- 5. Tạo bảng Hóa đơn
CREATE TABLE tbl_Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    OrderDate DATETIME DEFAULT GETDATE(),
    TotalAmount DECIMAL(18,2) NOT NULL,
    CustomerPaid DECIMAL(18,2) NOT NULL,
    ChangeAmount DECIMAL(18,2) NOT NULL,
    CreatedBy VARCHAR(50) FOREIGN KEY REFERENCES tbl_Users(Username),
    CustomerID INT FOREIGN KEY REFERENCES tbl_Customers(CustomerID)
);

GO

-- 6. Tạo bảng Chi tiết Hóa đơn
CREATE TABLE tbl_OrderDetails (
    DetailID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT FOREIGN KEY REFERENCES tbl_Orders(OrderID),
    BookID VARCHAR(20) FOREIGN KEY REFERENCES tbl_Books(BookID),
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(18,2) NOT NULL
);
GO

-- =======================================================
-- THÊM MOCK DATA ĐỂ DEMO
-- =======================================================
INSERT INTO tbl_Users (Username, PasswordHash, FullName, RoleID) VALUES 
('admin', '123456', N'Chủ Cửa Hàng', 'Admin'),
('staff01', '123456', N'Nhân viên bán hàng 1', 'Staff');

INSERT INTO tbl_Books (BookID, Title, Author, Price, StockQuantity) VALUES 
('978-123', N'Đắc Nhân Tâm', N'Dale Carnegie', 85000, 50),
('978-456', N'Nhà Giả Kim', N'Paulo Coelho', 65000, 20),
('978-789', N'Clean Code', N'Robert C. Martin', 250000, 5);

INSERT INTO tbl_Customers (FullName, Phone) VALUES 
(N'Khách Vãng Lai', '0000000000'),
(N'Nguyễn Văn A', '0912345678');
GO
