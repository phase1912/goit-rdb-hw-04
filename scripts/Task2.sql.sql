INSERT INTO authors (author_name)
VALUES 
('J.K. Rowling'),
('George Orwell');

INSERT INTO genres (genre_name)
VALUES 
('Fantasy'),
('Dystopia');

INSERT INTO books (title, publication_year, author_id, genre_id)
VALUES 
('Harry Potter and the Philosopher''s Stone', 1997, 1, 1),
('1984', 1949, 2, 2);

INSERT INTO users (username, email)
VALUES 
('alice', 'alice@example.com'),
('bob', 'bob@example.com');

INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date)
VALUES 
(1, 1, '2025-09-20', '2025-09-30'),
(2, 2, '2025-09-18', NULL);


SELECT 
    bb.borrow_id,
    u.username,
    u.email,
    b.title AS book_title,
    b.publication_year,
    a.author_name,
    g.genre_name,
    bb.borrow_date,
    bb.return_date
FROM borrowed_books bb
JOIN users u ON bb.user_id = u.user_id
JOIN books b ON bb.book_id = b.book_id
JOIN authors a ON b.author_id = a.author_id
JOIN genres g ON b.genre_id = g.genre_id;
