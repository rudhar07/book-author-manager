-- =============================================
-- Sample Data for Book Author Manager
-- 10 Authors and 10 Books
-- =============================================

-- Authors (10 rows)
INSERT INTO authors (first_name, last_name, email, nationality, birth_date) VALUES
('George', 'Orwell', 'george.orwell@books.com', 'British', '1903-06-25');
INSERT INTO authors (first_name, last_name, email, nationality, birth_date) VALUES
('Jane', 'Austen', 'jane.austen@books.com', 'British', '1775-12-16');
INSERT INTO authors (first_name, last_name, email, nationality, birth_date) VALUES
('Mark', 'Twain', 'mark.twain@books.com', 'American', '1835-11-30');
INSERT INTO authors (first_name, last_name, email, nationality, birth_date) VALUES
('Fyodor', 'Dostoevsky', 'fyodor.dostoevsky@books.com', 'Russian', '1821-11-11');
INSERT INTO authors (first_name, last_name, email, nationality, birth_date) VALUES
('Harper', 'Lee', 'harper.lee@books.com', 'American', '1926-04-28');
INSERT INTO authors (first_name, last_name, email, nationality, birth_date) VALUES
('Leo', 'Tolstoy', 'leo.tolstoy@books.com', 'Russian', '1828-09-09');
INSERT INTO authors (first_name, last_name, email, nationality, birth_date) VALUES
('Agatha', 'Christie', 'agatha.christie@books.com', 'British', '1890-09-15');
INSERT INTO authors (first_name, last_name, email, nationality, birth_date) VALUES
('Gabriel', 'Marquez', 'gabriel.marquez@books.com', 'Colombian', '1927-03-06');
INSERT INTO authors (first_name, last_name, email, nationality, birth_date) VALUES
('Toni', 'Morrison', 'toni.morrison@books.com', 'American', '1931-02-18');
INSERT INTO authors (first_name, last_name, email, nationality, birth_date) VALUES
('Haruki', 'Murakami', 'haruki.murakami@books.com', 'Japanese', '1949-01-12');

-- Books (10 rows)
INSERT INTO books (title, isbn, genre, price, published_date, author_id) VALUES
('1984', '978-0-452-28423-4', 'Dystopian', 15.99, '1949-06-08', 1);
INSERT INTO books (title, isbn, genre, price, published_date, author_id) VALUES
('Animal Farm', '978-0-451-52634-2', 'Political Satire', 12.50, '1945-08-17', 1);
INSERT INTO books (title, isbn, genre, price, published_date, author_id) VALUES
('Pride and Prejudice', '978-0-141-43951-8', 'Romance', 10.99, '1813-01-28', 2);
INSERT INTO books (title, isbn, genre, price, published_date, author_id) VALUES
('Adventures of Huckleberry Finn', '978-0-486-28061-5', 'Adventure', 9.99, '1884-12-10', 3);
INSERT INTO books (title, isbn, genre, price, published_date, author_id) VALUES
('Crime and Punishment', '978-0-486-41587-1', 'Psychological Fiction', 14.50, '1866-01-01', 4);
INSERT INTO books (title, isbn, genre, price, published_date, author_id) VALUES
('To Kill a Mockingbird', '978-0-060-93546-7', 'Southern Gothic', 18.00, '1960-07-11', 5);
INSERT INTO books (title, isbn, genre, price, published_date, author_id) VALUES
('War and Peace', '978-0-140-44793-4', 'Historical Fiction', 22.00, '1869-01-01', 6);
INSERT INTO books (title, isbn, genre, price, published_date, author_id) VALUES
('Murder on the Orient Express', '978-0-062-69386-6', 'Mystery', 13.99, '1934-01-01', 7);
INSERT INTO books (title, isbn, genre, price, published_date, author_id) VALUES
('One Hundred Years of Solitude', '978-0-060-88328-7', 'Magical Realism', 16.50, '1967-05-30', 8);
INSERT INTO books (title, isbn, genre, price, published_date, author_id) VALUES
('Norwegian Wood', '978-0-375-70402-4', 'Literary Fiction', 14.00, '1987-09-04', 10);
