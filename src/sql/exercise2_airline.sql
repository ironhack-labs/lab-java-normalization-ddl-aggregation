-- ============================================
-- EXERCISE 2: AIRLINE DATABASE NORMALIZATION
-- ============================================

-- Tables: customers, aircrafts, flights, bookings (3NF)

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    customer_status VARCHAR(20) DEFAULT 'None',
    total_mileage INT NOT NULL DEFAULT 0
);

CREATE TABLE aircrafts (
    aircraft_id INT PRIMARY KEY AUTO_INCREMENT,
    aircraft_name VARCHAR(100) NOT NULL UNIQUE,
    total_seats INT NOT NULL CHECK (total_seats > 0)
);

CREATE TABLE flights (
    flight_id INT PRIMARY KEY AUTO_INCREMENT,
    flight_number VARCHAR(10) NOT NULL UNIQUE,
    aircraft_id INT NOT NULL,
    mileage INT NOT NULL CHECK (mileage > 0),
    FOREIGN KEY (aircraft_id) REFERENCES aircrafts(aircraft_id)
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    flight_id INT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id)
);

-- Insert Data
INSERT INTO aircrafts (aircraft_name, total_seats) VALUES
('Boeing 747', 400), ('Airbus A330', 236), ('Boeing 777', 264);

INSERT INTO customers (customer_name, customer_status, total_mileage) VALUES
('Agustine Riviera', 'Silver', 115235), ('Alaina Sepulvida', 'None', 6008),
('Tom Jones', 'Gold', 205767), ('Sam Rio', 'None', 2653),
('Jessica James', 'Silver', 127656), ('Ana Janco', 'Silver', 136773),
('Jennifer Cortez', 'Gold', 300582), ('Christian Janco', 'Silver', 14642);

INSERT INTO flights (flight_number, aircraft_id, mileage) VALUES
('DL143', 1, 135), ('DL122', 2, 4370), ('DL53', 3, 2078),
('DL222', 3, 1765), ('DL37', 1, 531);

INSERT INTO bookings (customer_id, flight_id) VALUES
(1,1),(1,2),(2,2),(3,2),(3,3),(4,1),(5,1),(5,2),(6,4),(7,4),(8,4);
