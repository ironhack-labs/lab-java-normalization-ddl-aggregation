CREATE DATABASE IF NOT EXISTS blogdb;
USE blogdb;

-- Exercise 1:
CREATE TABLE authors(
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL
);
CREATE TABLE posts(
id INT AUTO_INCREMENT PRIMARY KEY,
author_id INT NOT NULL,
title VARCHAR(40) NOT NULL,
word_count INT NOT NULL,
views INT NOT NULL,
FOREIGN KEY (author_id) REFERENCES authors(id)
);
INSERT INTO authors (name) VALUES
('Maria Charlotte'),
('Juan Perez'),
('Gemma Alcocer');
INSERT INTO posts (author_id, title, word_count, views) VALUES
(1, 'Best Paint Colors', 814, 14),
(2, 'Small Space Decorating Tips', 1146, 221),
(1, 'Hot Accessories', 986, 105),
(1, 'Mixing Textures', 765, 22),
(2, 'Kitchen Refresh', 1242, 307),
(1, 'Homemade Art Hacks', 1002, 193),
(3, 'Refinishing Wood Floors', 1571, 7542);

SELECT 
    a.name AS "Author", 
    p.title, 
    p.views 
FROM posts p 
JOIN authors a ON p.author_id = a.id;

-- Exercise 2:
CREATE DATABASE IF NOT EXISTS airlinedb;
USE airlinedb;

CREATE TABLE aircrafts (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    total_seats INT NOT NULL
);
CREATE TABLE flights (
    flight_number VARCHAR(10) PRIMARY KEY,
    aircraft_id INT NOT NULL,
    mileage INT NOT NULL,
    FOREIGN KEY (aircraft_id) REFERENCES aircrafts(id)
);
CREATE TABLE customers (
    id INT PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    status VARCHAR(20) NOT NULL,
    total_mileage INT NOT NULL
);
CREATE TABLE bookings (
    id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    flight_number VARCHAR(10) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id),
    FOREIGN KEY (flight_number) REFERENCES flights(flight_number),
    UNIQUE (customer_id, flight_number)
);
INSERT INTO aircrafts VALUES
(1, 'Boeing 747', 400),
(2, 'Airbus A330', 236),
(3, 'Boeing 777', 264);

INSERT INTO flights VALUES
('DL143', 1, 135),
('DL122', 2, 4370),
('DL53', 3, 2078),
('DL222', 3, 1765),
('DL37', 1, 531);

INSERT INTO customers VALUES
(1, 'Agustine Riviera', 'Silver', 115235),
(2, 'Alaina Sepulvida', 'None', 6008),
(3, 'Tom Jones', 'Gold', 205767),
(4, 'Sam Rio', 'None', 2653),
(5, 'Jessica James', 'Silver', 127656),
(6, 'Ana Janco', 'Silver', 136773),
(7, 'Jennifer Cortez', 'Gold', 300582),
(8, 'Christian Janco', 'Silver', 14642);

INSERT INTO bookings VALUES
(1, 1, 'DL143'),
(2, 1, 'DL122'),
(3, 2, 'DL122'),
(4, 3, 'DL122'),
(5, 3, 'DL53'),
(6, 3, 'DL222'),
(7, 4, 'DL143'),
(8, 4, 'DL37'),
(9, 5, 'DL143'),
(10, 5, 'DL122'),
(11, 6, 'DL222'),
(12, 7, 'DL222'),
(13, 8, 'DL222');

SELECT 
    c.name AS "Customer Name", 
    b.flight_number AS "Flight Number", 
    a.name AS "Aircraft Model", 
    f.mileage AS "Distance"
FROM customers c 
JOIN bookings b ON c.id = b.customer_id 
JOIN flights f ON b.flight_number = f.flight_number 
JOIN aircrafts a ON f.aircraft_id = a.id 
ORDER BY c.name;