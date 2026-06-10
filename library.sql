-- ============================================
-- Library Management System
-- A simple SQL database project
-- Author: Saja Barake
-- ============================================

-- ----------------------------------------
-- 1. CREATE TABLES
-- ----------------------------------------

-- Table: Books
CREATE TABLE Books (
    book_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    author TEXT,
    is_available INTEGER DEFAULT 1
);

-- Table: Members
CREATE TABLE Members (
    member_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT
);

-- Table: Loans (links Books and Members)
CREATE TABLE Loans (
    loan_id INTEGER PRIMARY KEY,
    book_id INTEGER,
    member_id INTEGER,
    loan_date TEXT,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

-- ----------------------------------------
-- 2. INSERT SAMPLE DATA
-- ----------------------------------------

INSERT INTO Books (book_id, title, author) VALUES
(1, 'The Alchemist', 'Paulo Coelho'),
(2, 'Clean Code', 'Robert Martin'),
(3, 'Atomic Habits', 'James Clear'),
(4, 'Deep Learning', 'Ian Goodfellow'),
(5, 'The Pragmatic Programmer', 'Andrew Hunt');

INSERT INTO Members (member_id, name, email) VALUES
(1, 'Saja Barake', 'saja@email.com'),
(2, 'Ahmad Ali', 'ahmad@email.com'),
(3, 'Lina Hassan', 'lina@email.com');

INSERT INTO Loans (loan_id, book_id, member_id, loan_date) VALUES
(1, 2, 1, '2026-06-01'),
(2, 4, 1, '2026-06-03'),
(3, 1, 3, '2026-06-05');

-- ----------------------------------------
-- 3. QUERIES
-- ----------------------------------------

-- Query 1: Show who borrowed which book (joins all three tables)
SELECT
    Members.name AS member_name,
    Books.title AS book_title,
    Loans.loan_date
FROM Loans
JOIN Members ON Loans.member_id = Members.member_id
JOIN Books ON Loans.book_id = Books.book_id;

-- Query 2: Show only available books
SELECT title, author
FROM Books
WHERE is_available = 1;

-- Query 3: Count how many books each member borrowed
SELECT
    Members.name AS member_name,
    COUNT(Loans.loan_id) AS total_loans
FROM Members
LEFT JOIN Loans ON Members.member_id = Loans.member_id
GROUP BY Members.name;
