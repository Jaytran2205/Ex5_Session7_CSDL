use ss7;
-- Scalar Subquery (Truy vấn lồng đơn trị) là một câu lệnh SELECT nằm gọn trong danh sách các cột của một câu lệnh SELECT khác và chỉ trả về duy nhất một giá trị đơn
-- khi dung scalar Subquery se chay de lay gia trung binh de dat canh gia cua khoa hoc de thuc hien phep tru
-- giữ được danh tính từng khóa học, dữ liệu so sánh mà không làm thay đổi cấu trúc bảng
CREATE TABLE Courses (
    id INT PRIMARY KEY,
    title VARCHAR(100),
    price DECIMAL(15, 2)
);
SELECT 
    title, 
    price,
    price - (SELECT AVG(price) FROM Courses) AS another_price
FROM Courses;