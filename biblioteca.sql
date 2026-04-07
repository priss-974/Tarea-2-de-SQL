SHOW TABLES;
CREATE DATABASE biblioteca;
use biblioteca;

Create table authors (
    id int auto_increment primary key,
    name varchar(100) not null
);

create table genres (
    id int auto_increment primary key,
    name varchar(100) not null
);

create table books (
	id int auto_increment primary key,
    title varchar(150) not null,
    author_id int,
    genre_id int,
    foreign key (author_id) references authors(id),
    foreign key (genre_id) references genres(id)
);

create table patrons (
    id int auto_increment primary key,
    name varchar(100) not null
);

create table reservations (
    id int auto_increment primary key,
    book_id int,
    patron_id int,
    date DATE,
    foreign key (book_id) references books(id),
    foreign key (patron_id) references patrons(id)
);

INSERT INTO authors (name) VALUES
('Gabriel garcia marquez'),
('Mario vargas llosa'),
('isabel allende'),
('julio cortazar');

INSERT INTO genres (name) VALUES
('Novela'),
('fantasia'),
('drama');

INSERT INTO books (title, author_id, genre_id) VALUES
('CIEN AÑOS DE SOLEDAD', 1, 1),
('LA CIUDAD Y LOS PERROS', 2, 3),
('LA CASA DE LOS ESPIRITUS', 3, 1),
('RAYELA', 4, 1),
('LIBROS SIN RESRVAS', 2, 2);

INSERT INTO patrons (name) VALUES
('Ana'),
('Max'),
('Luis'),
('Maria');

INSERT INTO reservations (book_id, patron_id, date) VALUES
(1,1,'2025-01-01'),
(1,2,'2025-08-04'),
(2,3,'2026-02-05'),
(3,1,'2026-02-10'),
(3,1,'2026-03-01'),
(4,2,'2026-03-05');

SELECT * FROM books;
SELECT * FROM authors;
SELECT * FROM genres;
SELECT * FROM patrons;
SELECT * FROM reservations;

-- 1. Mostrar todos los libros
SELECT * FROM books;

-- 2. Mostrar libros con su autor
SELECT b.title, a.name AS author
FROM books b
JOIN authors a ON b.author_id = a.id;

-- 3. Mostrar libros con su género
SELECT b.title, g.name AS genre
FROM books b
JOIN genres g ON b.genre_id = g.id;

-- 4. Mostrar libros con autor y género
SELECT b.title, a.name AS author, g.name AS genre
FROM books b
JOIN authors a ON b.author_id = a.id
JOIN genres g ON b.genre_id = g.id;

-- 5. Mostrar todas las reservas
SELECT * FROM reservations;

-- 6. Mostrar reservas con nombre del cliente
SELECT r.id, p.name AS patron, r.date
FROM reservations r
JOIN patrons p ON r.patron_id = p.id;

-- 7. Mostrar reservas con libro y cliente
SELECT r.id, b.title, p.name, r.date
FROM reservations r
JOIN books b ON r.book_id = b.id
JOIN patrons p ON r.patron_id = p.id;

-- 8. Mostrar libros que han sido reservados
SELECT DISTINCT b.title
FROM books b
JOIN reservations r ON b.id = r.book_id;

-- 9. Mostrar libros que NO han sido reservados
SELECT b.title
FROM books b
LEFT JOIN reservations r ON b.id = r.book_id
WHERE r.id IS NULL;

-- 10. Contar número de libros por género
SELECT g.name, COUNT(b.id) AS total_libros
FROM genres g
LEFT JOIN books b ON g.id = b.genre_id
GROUP BY g.name;

-- 11. Contar reservas por libro
SELECT b.title, COUNT(r.id) AS total_reservas
FROM books b
LEFT JOIN reservations r ON b.id = r.book_id
GROUP BY b.title;

-- 12. Mostrar el libro más reservado
SELECT b.title, COUNT(r.id) AS total_reservas
FROM books b
JOIN reservations r ON b.id = r.book_id
GROUP BY b.title
ORDER BY total_reservas DESC
LIMIT 1;

-- 13. Mostrar clientes con más reservas
SELECT p.name, COUNT(r.id) AS total_reservas
FROM patrons p
JOIN reservations r ON p.id = r.patron_id
GROUP BY p.name
ORDER BY total_reservas DESC;

-- 14. Mostrar reservas realizadas en 2026
SELECT *
FROM reservations
WHERE YEAR(date) = 2026;

-- 15. Mostrar autores con cantidad de libros
SELECT a.name, COUNT(b.id) AS total_libros
FROM authors a
LEFT JOIN books b ON a.id = b.author_id
GROUP BY a.name;


