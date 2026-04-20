CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    total_orders INT
);

INSERT INTO Users (user_id, customer_name, total_orders) VALUES
(1, 'Nguyen Van A', 600),  
(2, 'Tran Thi B', 250),    
(3, 'Le Van C', 50),       
(4, 'Pham Thi D', NULL),  
(5, 'Hoang Van E', 100),  
(6, 'Nguyen Van F', 500);  
SELECT 
    customer_name AS Tên_Khách_Hàng,
    CASE 
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders BETWEEN 100 AND 500 THEN 'Vàng'
        WHEN total_orders < 100 THEN 'Bạc'
        WHEN total_orders IS NULL THEN 'Chưa có dữ liệu'
    END AS Xep_Hang
FROM Users;

