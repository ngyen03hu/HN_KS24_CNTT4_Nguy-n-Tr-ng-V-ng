
CREATE DATABASE IF NOT EXISTS Library_Session04;
USE Library_Session04;

-- CÂU 1: TẠO CƠ SỞ DỮ LIỆU
-- BẢNG READER
CREATE TABLE Reader (
    reader_id INT AUTO_INCREMENT PRIMARY KEY,
    reader_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    register_date DATE DEFAULT CURRENT_DATE
);

-- BẢNG BOOK
CREATE TABLE Book (
    book_id INT PRIMARY KEY,
    book_title VARCHAR(150) NOT NULL,
    author VARCHAR(100),
    publish_year INT CHECK (publish_year >= 1900)
);

-- BẢNG BORROW
CREATE TABLE Borrow (
    reader_id INT,
    book_id INT,
    borrow_date DATE DEFAULT CURRENT_DATE,
    return_date DATE,
    PRIMARY KEY (reader_id, book_id, borrow_date),
    FOREIGN KEY (reader_id) REFERENCES Reader(reader_id),
    FOREIGN KEY (book_id) REFERENCES Book(book_id)
);

-- CÂU 2. ALTER TABLE

-- Thêm cột email
ALTER TABLE Reader
ADD email VARCHAR(100) UNIQUE;

-- Sửa kiểu dữ liệu 
ALTER TABLE Book
MODIFY author VARCHAR(150);

-- Ràng buộc 
ALTER TABLE Borrow
ADD CONSTRAINT chk_return_date
CHECK (return_date IS NULL OR return_date >= borrow_date);

-- CÂU 3. DML

-- Thêm dữ liệu bảng Reader
INSERT INTO Reader (reader_id, reader_name, phone, email, register_date) VALUES
(1, 'Nguyễn Văn An', '0901234567', 'an.nguyen@gmail.com', '2024-09-01'),
(2, 'Trần Thị Bình', '0912345678', 'binh.tran@gmail.com', '2024-09-05'),
(3, 'Lê Minh Châu', '0923456789', 'chau.le@gmail.com', '2024-09-10');

-- Thêm dữ liệu bảng Book
INSERT INTO Book (book_id, book_title, author, publish_year) VALUES
(101, 'Lập trình C căn bản', 'Nguyễn Văn A', 2018),
(102, 'Cơ sở dữ liệu', 'Trần Thị B', 2020),
(103, 'Lập trình Java', 'Lê Minh C', 2019),
(104, 'Hệ quản trị MySQL', 'Phạm Văn D', 2021);

-- Thêm dữ liệu bảng 
INSERT INTO Borrow (reader_id, book_id, borrow_date, return_date) VALUES
(1, 101, '2024-09-15', NULL),
(1, 102, '2024-09-15', '2024-09-25'),
(2, 103, '2024-09-18', NULL);

-- CẬP NHẬT DỮ LIỆU 

UPDATE Borrow
SET return_date = '2024-10-01'
WHERE reader_id = 1;

UPDATE Book
SET publish_year = 2023
WHERE publish_year >= 2021;

-- XÓA DỮ LIỆU

DELETE FROM Borrow
WHERE borrow_date < '2024-09-18';

-- TRUY VẤN DỮ LIỆU

SELECT * FROM Reader;
SELECT * FROM Book;
SELECT * FROM Borrow;

SELECT 
    r.reader_name,
    b.book_title,
    br.borrow_date,
    br.return_date
FROM Borrow br
JOIN Reader r ON br.reader_id = r.reader_id
JOIN Book b ON br.book_id = b.book_id;
