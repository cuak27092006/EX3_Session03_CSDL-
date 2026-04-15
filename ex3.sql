/*
Phân tích bài toán (T/O)
 Xác định Input / Output
Input
		Bảng dữ liệu: CUSTOMERS
		Các cột liên quan:
		City
		LastPurchaseDate
		Email
		Status
Output
		Các cột cần lấy:
		FullName
		Email	
Giải pháp
Để đảm bảo dữ liệu đúng và không gây lỗi hệ thống, cần áp dụng các điều kiện:
		City = N'Hà Nội'
		→ Lọc khách hàng theo khu vực
		LastPurchaseDate < '2025-10-01'
		→ Đảm bảo khách hàng đã không mua hàng hơn 6 tháng
		Email IS NOT NULL
		→ Loại bỏ khách hàng không có email (tránh lỗi khi gửi mail)
		Status = 'Active'
		→ Chỉ lấy tài khoản còn hoạt động (loại bỏ tài khoản bị khóa)
        */
USE sesion03;
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE, 
    Status VARCHAR(20),    
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
);

INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
(N'Nguyễn Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-28', 'Active'),
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2025-02-10', 'Active'),
(N'Lê Văn C', NULL, N'Hà Nội', '2025-01-15', 'Active'), 
(N'Phạm Hồng D', 'phd@gmail.com', N'Hà Nội', '2024-12-01', 'Locked'), 
(N'Hoàng Văn E', 'ehv@gmail.com', N'TP HCM', '2025-03-01', 'Active'); 

SELECT FullName, Email
FROM CUSTOMERS
WHERE City = N'Hà Nội'
  AND LastPurchaseDate < '2025-10-01'
  AND Email IS NOT NULL
  AND Status = 'Active';