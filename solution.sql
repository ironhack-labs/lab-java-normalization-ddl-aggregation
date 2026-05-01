-- EXERCISE 1

CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(255) NOT NULL
);

CREATE TABLE posts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    word_count INT,
    views INT,
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES authors(id)
);
INSERT INTO authors (author_name) VALUES ('Maria Charlotte'), ('Juan Perez'), ('Gemma Alcocer');

INSERT INTO posts (title, word_count, views, author_id) VALUES
('Best Paint Colors', 814, 14, 1),
('Small Space Decorating Tips', 1146, 221, 2),
('Hot Accessories', 986, 105, 1),
('Mixing Textures', 765, 22, 1),
('Kitchen Refresh', 1242, 307, 2),
('Homemade Art Hacks', 1002, 193, 1),
('Refinishing Wood Floors', 1571, 7542, 3);

-- EXERCISE 2

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(255) NOT NULL,
    customer_status VARCHAR(50),
    total_customer_mileage INT
);

CREATE TABLE aircrafts (
    aircraft_id INT AUTO_INCREMENT PRIMARY KEY,
    aircraft_model VARCHAR(255) UNIQUE NOT NULL,
    total_seats INT NOT NULL
);

CREATE TABLE flights (
    flight_number VARCHAR(50) PRIMARY KEY,
    aircraft_id INT,
    flight_mileage INT,
    FOREIGN KEY (aircraft_id) REFERENCES aircrafts(aircraft_id)
);

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    flight_number VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers(id),
    FOREIGN KEY (flight_number) REFERENCES flights(flight_number)
);

-- EXERCISE 3

-- Total number of flights:
SELECT COUNT(DISTINCT flight_number) FROM flights;

-- Average flight distance:
SELECT AVG(flight_mileage) FROM flights;

-- Average number of seats per aircraft:
SELECT AVG(total_seats) FROM aircrafts;

-- Average miles flown by customers, grouped by status:
SELECT customer_status, AVG(total_customer_mileage) FROM customers GROUP BY customer_status;

-- Max miles flown by customers, grouped by status:
SELECT customer_status, MAX(total_customer_mileage) FROM customers GROUP BY customer_status;

-- Number of aircrafts with "Boeing" in their name:
SELECT COUNT() FROM aircrafts WHERE aircraft_model LIKE '%Boeing%';

-- Flights with distance between 300 and 2000 miles:
SELECT FROM flights WHERE flight_mileage BETWEEN 300 AND 2000;

-- Average flight distance booked, grouped by customer status:
SELECT c.customer_status, AVG(f.flight_mileage)
FROM bookings b
JOIN customers c ON b.customer_id = c.id
JOIN flights f ON b.flight_number = f.flight_number
GROUP BY c.customer_status;

-- Most booked aircraft among Gold status members:
SELECT a.aircraft_model, COUNT(*) AS total_bookings
FROM bookings b
JOIN customers c ON b.customer_id = c.id
JOIN flights f ON b.flight_number = f.flight_number
JOIN aircrafts a ON f.aircraft_id = a.aircraft_model
WHERE c.customer_status = 'Gold'
GROUP BY a.aircraft_model
ORDER BY total_bookings DESC
LIMIT 1;