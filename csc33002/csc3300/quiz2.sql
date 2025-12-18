CREATE TABLE tblBooks(
	book_id INT AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(255) NOT NULL,
    status VARCHAR(50) NOT NULL,
    PRIMARY KEY(book_id)
);
CREATE TABLE tblBorrowed(
	borrow_id VARCHAR(50),
    book_id INT NOT NULL,
    borrower_name VARCHAR(255) NOT NULL,
    borrow_date DATE NOT NULL,
    PRIMARY KEY(borrow_id),
    FOREIGN KEY (book_id) references tblBooks(book_id)
);

DELIMITER $$
CREATE TRIGGER update_status
AFTER INSERT ON tblBooks  
FOR EACH ROW
BEGIN
	INSERT INTO tblBooks (tblBooks.status) VALUES ("New-Available");
END $$
DELIMITER ;


INSERT INTO tblBooks (title, author, status) VALUES ('To Kill a Mockingbird', 'Harper Lee', 'Available'), ('1984', 'George Orwell', 'Available');
INSERT INTO tblBorrowed (borrow_id, book_id, borrower_name, borrow_date)
VALUES ('e43311de-d036-4847-b92f-31a10cccf7ad', (SELECT book_id FROM tblBooks WHERE title = 'To Kill a Mockingbird' LIMIT 1), 'John Doe', '2024-11-05'), 
('a6382954-9c4b-4399-bd76-46dd2050390d', (SELECT book_id FROM tblBooks WHERE title = '1984' LIMIT 1), 'Jane Smith', '2024-11-05');
