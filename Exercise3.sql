SELECT COUNT(DISTINCT flight_number) 
FROM flights;
SELECT AVG(flight_mileage) 
FROM flights;

SELECT AVG(total_seats) 
FROM aircrafts;

SELECT status, AVG(total_mileage) 
FROM customers 
GROUP BY status;  

SELECT status, MAX(total_mileage) 
FROM customers 
GROUP BY status;

SELECT COUNT(*) 
FROM aircrafts 
WHERE aircraft_name LIKE '%Boeing%';

SELECT * 
FROM flights 
WHERE flight_mileage BETWEEN 300 AND 2000;

SELECT c.status, AVG(f.flight_mileage)
FROM bookings b
JOIN customers c ON b.customer_id = c.customer_id
JOIN flights f ON b.flight_id = f.flight_id
GROUP BY c.status;

SELECT a.aircraft_name, COUNT(*) AS total_bookings
FROM bookings b
JOIN customers c ON b.customer_id = c.customer_id
JOIN flights f ON b.flight_id = f.flight_id
JOIN aircrafts a ON f.aircraft_id = a.aircraft_id
WHERE c.status = 'Gold'
GROUP BY a.aircraft_name
ORDER BY total_bookings DESC
FETCH FIRST 1 ROW ONLY;


CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    status VARCHAR(20) CHECK (status IN ('Gold','Silver','None')),
    total_mileage INT DEFAULT 0 CHECK (total_mileage >= 0)
);

CREATE TABLE aircrafts (
    aircraft_id INT PRIMARY KEY,
    aircraft_name VARCHAR(100) NOT NULL,
    total_seats INT NOT NULL CHECK (total_seats > 0)
);

CREATE TABLE flights (
    flight_id INT PRIMARY KEY,
    flight_number VARCHAR(10) UNIQUE NOT NULL,
    aircraft_id INT NOT NULL,
    flight_mileage INT CHECK (flight_mileage > 0),
    FOREIGN KEY (aircraft_id) REFERENCES aircrafts(aircraft_id)
);

