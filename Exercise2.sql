CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    status VARCHAR(20),
    total_mileage INT
);

CREATE TABLE aircrafts (
    aircraft_id INT PRIMARY KEY,
    aircraft_name VARCHAR(100),
    total_seats INT
);

CREATE TABLE flights (
    flight_id INT PRIMARY KEY,
    flight_number VARCHAR(10),
    aircraft_id INT,
    flight_mileage INT,
    FOREIGN KEY (aircraft_id) REFERENCES aircrafts(aircraft_id)
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    customer_id INT,
    flight_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id)
);


INSERT INTO aircrafts VALUES
(1, 'Boeing 747', 400),
(2, 'Airbus A330', 236),
(3, 'Boeing 777', 264),
(4, 'Boeing 747', 531);


INSERT INTO flights VALUES
(1, 'DL143', 1, 135),
(2, 'DL122', 2, 4370),
(3, 'DL53', 3, 2078),
(4, 'DL222', 3, 1765),
(5, 'DL37', 4, 531);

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
(1, 1, 1),
(2, 1, 2),
(3, 2, 2),
(4, 3, 2),
(5, 3, 3),
(6, 1, 1),
(7, 4, 1),
(8, 1, 1),
(9, 3, 4),
(10, 5, 1),
(11, 4, 1),
(12, 6, 4),
(13, 7, 4),
(14, 5, 2),
(15, 4, 5),
(16, 8, 4);
