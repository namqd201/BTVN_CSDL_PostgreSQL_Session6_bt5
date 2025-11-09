
-- 1. TẠO BẢNG Course
CREATE TABLE Course (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100),
    instructor VARCHAR(50),
    price NUMERIC(10, 2),
    duration INT -- số giờ học
);

-- Dữ liệu mẫu ban đầu (Thêm ít nhất 6 khóa học)
INSERT INTO Course (title, instructor, price, duration) VALUES
('SQL Basics', 'Anh Khoa', 800000, 20),
('Python for Data Science', 'Chi Mai', 1800000, 45), -- Duration > 30
('Advanced SQL', 'Anh Khoa', 1200000, 35),           -- Duration > 30
('Database Design Demo', 'Minh Tri', 300000, 10),    -- Chứa từ 'Demo'
('Web Development Fundamentals', 'Thanh Tung', 2500000, 60), -- Duration > 30
('SQL Server Administration', 'Anh Khoa', 1500000, 25);


-- 2. Cập nhật giá tăng 15% cho các khóa học có thời lượng trên 30 giờ
UPDATE Course
SET price = price * 1.15
WHERE duration > 30;


-- 3. Xóa khóa học có tên chứa từ khóa “Demo”
DELETE FROM Course
WHERE title ILIKE '%Demo%';

-- 4. Hiển thị các khóa học có tên chứa từ “SQL” (không phân biệt hoa thường)
SELECT
    id,
    title,
    instructor
FROM
    Course
WHERE
    title ILIKE '%SQL%';


-- 5. Lấy 3 khóa học có giá nằm giữa 500,000 và 2,000,000, sắp xếp theo giá giảm dần
SELECT
    id,
    title,
    price
FROM
    Course
WHERE
    price BETWEEN 500000 AND 2000000
ORDER BY
    price DESC
LIMIT 3;