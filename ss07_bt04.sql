-- Scalar Subquery cho phép "nhúng" một giá trị tổng quát (như trung bình) vào từng dòng chi tiết mà không cần gộp nhóm dữ liệu, 
-- giúp thực hiện phép tính so sánh trực tiếp trên mỗi bản ghi

SELECT 
    title, 
    price,
    price - (SELECT AVG(price) FROM Courses) AS Price_Difference
FROM Courses;