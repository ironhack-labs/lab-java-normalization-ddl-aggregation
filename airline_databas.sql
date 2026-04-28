CREATE DATABASE IF NOT EXISTS airline_db;
USE airline_db;


CREATE TABLE aircraft
(
    model       VARCHAR(50) PRIMARY KEY,
    total_seats INT NOT NULL
);


CREATE TABLE customer
(
    id                     INT PRIMARY KEY AUTO_INCREMENT,
    customer_name          VARCHAR(100) NOT NULL,
    customer_status        VARCHAR(20),
    total_customer_mileage INT
);


CREATE TABLE flight
(
    flight_number  VARCHAR(10) PRIMARY KEY,
    aircraft_model VARCHAR(50),
    flight_mileage INT NOT NULL,
    FOREIGN KEY (aircraft_model) REFERENCES aircraft (model)
);


CREATE TABLE booking
(
    id            INT PRIMARY KEY AUTO_INCREMENT,
    customer_id   INT,
    flight_number VARCHAR(10),
    FOREIGN KEY (customer_id) REFERENCES customer (id),
    FOREIGN KEY (flight_number) REFERENCES flight (flight_number)
);

INSERT INTO aircraft (model, total_seats)
VALUES ('Boeing 747', 400),
       ('Airbus A330', 236),
       ('Boeing 777', 264);

INSERT INTO customer (customer_name, customer_status, total_customer_mileage)
VALUES ('Agustine Riviera', 'Silver', 115235),
       ('Alaina Sepulvida', 'None', 6008),
       ('Tom Jones', 'Gold', 205767),
       ('Sam Rio', 'None', 2653),
       ('Jessica James', 'Silver', 127656),
       ('Ana Janco', 'Silver', 136773),
       ('Jennifer Cortez', 'Gold', 300582),
       ('Christian Janco', 'Silver', 14642);

INSERT INTO flight (flight_number, aircraft_model, flight_mileage)
VALUES ('DL143', 'Boeing 747', 1351),
       ('DL122', 'Airbus A330', 4370),
       ('DL53', 'Boeing 777', 2078),
       ('DL222', 'Boeing 777', 1765),
       ('DL37', 'Boeing 747', 531);


INSERT INTO booking (customer_id, flight_number)
VALUES (1, 'DL143'),
       (1, 'DL122'),
       (2, 'DL122'),
       (3, 'DL122'),
       (3, 'DL53'),
       (4, 'DL143'),
       (3, 'DL222'),
       (5, 'DL143'),
       (6, 'DL222'),
       (7, 'DL222'),
       (5, 'DL122'),
       (4, 'DL37'),
       (8, 'DL222');




SELECT COUNT(DISTINCT flight_number) FROM flight;


SELECT AVG(flight_mileage) FROM flight;


SELECT AVG(total_seats) FROM aircraft;


SELECT customer_status, AVG(total_customer_mileage)
FROM customer GROUP BY customer_status;


SELECT customer_status, MAX(total_customer_mileage)
FROM customer GROUP BY customer_status;


SELECT COUNT(*) FROM aircraft WHERE model LIKE '%Boeing%';


SELECT * FROM flight WHERE flight_mileage BETWEEN 300 AND 2000;


SELECT c.customer_status, AVG(f.flight_mileage)
FROM booking b
         JOIN customer c ON b.customer_id = c.id
         JOIN flight f ON b.flight_number = f.flight_number
GROUP BY c.customer_status;


SELECT a.model, COUNT(*) AS total_bookings
FROM booking b
         JOIN customer c ON b.customer_id = c.id
         JOIN flight f ON b.flight_number = f.flight_number
         JOIN aircraft a ON f.aircraft_model = a.model
WHERE c.customer_status = 'Gold'
GROUP BY a.model
ORDER BY total_bookings DESC
LIMIT 1;