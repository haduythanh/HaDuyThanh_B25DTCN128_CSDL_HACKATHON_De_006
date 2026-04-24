CREATE DATABASE BookShop;
USE BookShop;

DROP DATABASE BookShop;

CREATE TABLE Users (
	user_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Categories (
	category_id VARCHAR(5) PRIMARY KEY NOT NULL,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Book (
	book_id VARCHAR(5) PRIMARY KEY NOT NULL,
    title VARCHAR(100) NOT NULL UNIQUE,
    category_id VARCHAR(5) NOT NULL,
    price DECIMAL(10, 2) CHECK(price > 0) NOT NULL,
    stock INT CHECK(stock > 0) NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Borrows (
	borrow_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id VARCHAR(5) NOT NULL,
    book_id VARCHAR(5) NOT NULL,
    status  VARCHAR(20) NOT NULL,
    borrow_date DATE,
	FOREIGN KEY (user_id) REFERENCES Users(user_id),
	FOREIGN KEY (book_id) REFERENCES Book(book_id)
);

INSERT INTO Users(user_id, full_name, email, phone) VALUES
('U01', 'Nguyễn Văn An', 'a@m.com', '0912345678'),
('U02', 'Trần Thị Bích', 'b@m.com', '0923456789'),
('U03', 'Lê Hoàng Minh', 'mi@m.com', '0934567890'),
('U04', 'Phạm Thu Hà', 'h@m.com', '0945678901'),
('U05', 'Võ Quốc Huy', 'hu@gmail.com', '0956789012');

INSERT INTO Categories(category_id, category_name) VALUES
('C01', 'IT'),
('C02', 'Literature'),
('C03', 'Science'),
('C04', 'History ');

INSERT INTO Book(book_id, title, category_id, price, stock) VALUES
('B01', 'Clean Code', 'C01', 250000, 10),
('B02', 'Design Pattern', 'C01', 300000, 5),
('B03', 'Tat Den', 'C02', 50000, 20),
('B04', 'Universe', 'C03', 150000, 8),
('B05', 'Sapiens', 'C04', 200000, 15);

INSERT INTO Borrows(user_id, book_id, borrow_date, status) VALUES
('U01', 'B01', '2025-10-01', 'Borrowing'),
('U02', 'B03', '2025-10-02', 'Returned'),
('U01', 'B02', '2025-10-03', 'Returned'),
('U04', 'B05', '2025-10-04', 'Lost'),
('U05', 'B01', '2025-10-05', 'Borrowing');

SELECT * FROM Users;
SELECT * FROM Categories;
SELECT * FROM Book;
SELECT * FROM Borrows;

-- Phan 1:
UPDATE Book
SET stock = stock + 10, price = price * 1.05 
WHERE book_id = 'B05';

UPDATE Users
SET phone = '0999999999'
WHERE user_id = 'U03';

DELETE FROM Borrows
WHERE status = 'Returned' 
AND borrow_date < '2025-10-03';

-- Phan 2:
SELECT book_id, title , price FROM Book
WHERE price BETWEEN 100000 AND 250000;

SELECT full_name, email FROM Users
WHERE full_name LIKE '%Nguyen%';

SELECT borrow_id, user_id, borrow_date FROM Borrows
ORDER BY borrow_date DESC;

SELECT * FROM Book
ORDER BY price DESC
LIMIT 3;

SELECT title, stock FROM Book 
LIMIT 2 OFFSET 2;

-- Phan 3:
-- Cau 11
SELECT bo.borrow_id, u.full_name, b.title, bo.borrow_date FROM Borrows AS bo
INNER JOIN Users AS u
ON bo.user_id = u.user_id
INNER JOIN Book AS b
ON bo.book_id = b.book_id
WHERE bo.status = 'Borrowing';

-- Cau 12
SELECT category_name, b.title FROM Categories AS c
INNER JOIN Book AS b
ON c.category_id = b.category_id;

-- Cau 13
SELECT status , COUNT(status) AS Total_Borrows FROM Borrows
WHERE status = 'Borrowing';

-- Cau 14
SELECT u.full_name, COUNT(status) AS Total_Borrows FROM Borrows AS b
INNER JOIN Users AS u
ON b.user_id = u.user_id
WHERE b.status = 'Borrowing'
GROUP BY u.full_name;

-- Cau 15
SELECT book_id, title, price FROM Book
WHERE price < (SELECT AVG(price) FROM Book);

