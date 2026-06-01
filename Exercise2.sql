STEP1/2

-- Raw table has three independent entities mixed together:
--   - Customer (name, status, total_mileage) → depends only on customer
--   - Aircraft (name, total_seats) → depends only on aircraft
--   - Flight (flight_number, mileage, aircraft) → depends only on flight
--   - Booking → junction between customer and flight
--

-- STEP3 

-- Aircrafts table

CREATE TABLE aircrafts (
    id          INT PRIMARY KEY AUTO_INCREMENT,
    name        VARCHAR(100) NOT NULL,
    total_seats INT NOT NULL);

-- Customers table

CREATE TABLE customers (
    id              INT PRIMARY KEY AUTO_INCREMENT,
    name            VARCHAR(255) NOT NULL,
    status          VARCHAR(50),
    total_mileage   INT);

-- Flights table (references aircraft)

CREATE TABLE flights (
    flight_number   VARCHAR(10) PRIMARY KEY,
    aircraft_id     INT NOT NULL,
    mileage         INT NOT NULL,
    FOREIGN KEY (aircraft_id) REFERENCES aircrafts(id));

-- Bookings table (junction: customer ↔ flight)

CREATE TABLE bookings (
    id              INT PRIMARY KEY AUTO_INCREMENT,
    customer_id     INT NOT NULL,
    flight_number   VARCHAR(10) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id),
    FOREIGN KEY (flight_number) REFERENCES flights(flight_number));

-- STEP4

INSERT INTO aircrafts (name, total_seats) VALUES
('Boeing 747',  120),
('Airbus A330', 216),
('Boeing 777',  344);

INSERT INTO customers (name, status, total_mileage) VALUES
('Agustine Riviera', 'Silver', 1788235),
('Alaina Sepulvida', NULL,     62028),
('Tom Jones',        'Gold',   1345767),
('Sam Rio',          NULL,     269653),
('Jessica James',    'Silver', 1278676),
('Ana Janco',        'Silver', 13233273),
('Jennifer Cortez',  'Gold',   3220582),
('Christian Janco',  'Silver', 1466742);

INSERT INTO flights (flight_number, aircraft_id, mileage) VALUES
('DL143', 1, 1323),
('DL122', 2, 3479),
('DL53',  3, 2988),
('DL222', 3, 10065),
('DL37',  1, 539);

INSERT INTO bookings (customer_id, flight_number) VALUES
(1, 'DL143'),
(1, 'DL121'),
(2, 'DL122'),
(3, 'DL123'),
(3, 'DL53'),
(3, 'DL242'),
(4, 'DL143'),
(4, 'DL37'),
(5, 'DL143'),
(5, 'DL142'),
(6, 'DL222'),
(7, 'DL222'),
(8, 'DL262');