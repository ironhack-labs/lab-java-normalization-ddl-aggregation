-- ================================================================
-- Exercise 2: Normalize an Airline Database
-- ================================================================

-- Step 1: Normalization to 3NF
-- Original table had multiple redundancies:
--   - Customer information repeated for each booking
--   - Aircraft information repeated for each flight
--   - Flight information repeated for each booking
--
-- Normalized into 4 tables:
--   - customers (stores customer info and total mileage)
--   - aircrafts (stores aircraft models and seat capacity)
--   - flights (stores flight routes with FK to aircraft)
--   - bookings (junction table linking customers to flights)

-- ================================================================
-- Step 2: Functional Dependencies
-- ================================================================
-- Customer Name -> Customer Status, Total Customer Mileage
-- Aircraft -> Total Aircraft Seats
-- Flight Number -> Aircraft, Flight Mileage
-- Customer Name + Flight Number -> Booking (many-to-many relationship)

-- ================================================================
-- Step 3: DDL - CREATE TABLE statements with FOREIGN KEY constraints
-- ================================================================

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    status VARCHAR(20) CHECK (status IN ('Gold', 'Silver', 'None')),
    total_mileage INT DEFAULT 0 CHECK (total_mileage >= 0),
    UNIQUE(customer_name)
);

CREATE TABLE aircrafts (
    aircraft_id INT PRIMARY KEY AUTO_INCREMENT,
    aircraft_name VARCHAR(50) NOT NULL UNIQUE,
    total_seats INT NOT NULL CHECK (total_seats > 0)
);

CREATE TABLE flights (
    flight_number VARCHAR(10) PRIMARY KEY,
    aircraft_id INT NOT NULL,
    mileage INT NOT NULL CHECK (mileage > 0),
    FOREIGN KEY (aircraft_id) REFERENCES aircrafts(aircraft_id)
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    flight_number VARCHAR(10) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (flight_number) REFERENCES flights(flight_number)
);

-- ================================================================
-- Extra Challenge: Add indexes for performance improvement
-- ================================================================
CREATE INDEX idx_customer_status ON customers(status);
CREATE INDEX idx_bookings_customer ON bookings(customer_id);
CREATE INDEX idx_bookings_flight ON bookings(flight_number);
CREATE INDEX idx_flights_aircraft ON flights(aircraft_id);

-- ================================================================
-- Step 4: INSERT sample data
-- ================================================================

-- Insert customers (independent table)
INSERT INTO customers (customer_name, status, total_mileage) VALUES
('Agustine Riviera', 'Silver', 115235),
('Alaina Sepulvida', 'None', 6008),
('Tom Jones', 'Gold', 205767),
('Sam Rio', 'None', 2653),
('Jessica James', 'Silver', 127656),
('Ana Janco', 'Silver', 136773),
('Jennifer Cortez', 'Gold', 300582),
('Christian Janco', 'Silver', 14642);

-- Insert aircrafts (independent table)
INSERT INTO aircrafts (aircraft_name, total_seats) VALUES
('Boeing 747', 400),
('Airbus A330', 236),
('Boeing 777', 264);

-- Insert flights (depends on aircrafts)
INSERT INTO flights (flight_number, aircraft_id, mileage) VALUES
('DL143', 1, 135),    -- Boeing 747
('DL122', 2, 4370),   -- Airbus A330
('DL53', 3, 2078),    -- Boeing 777
('DL222', 3, 1765),   -- Boeing 777
('DL37', 1, 531);     -- Boeing 747

-- Insert bookings (depends on customers and flights)
-- Based on the original data, these are all the bookings:
INSERT INTO bookings (customer_id, flight_number) VALUES
-- Agustine Riviera bookings
(1, 'DL143'),
(1, 'DL122'),
(1, 'DL143'),
(1, 'DL143'),
(1, 'DL143'),
-- Alaina Sepulvida bookings
(2, 'DL122'),
-- Tom Jones bookings
(3, 'DL122'),
(3, 'DL53'),
(3, 'DL222'),
-- Sam Rio bookings
(4, 'DL143'),
(4, 'DL143'),
(4, 'DL37'),
-- Jessica James bookings
(5, 'DL143'),
(5, 'DL122'),
-- Ana Janco bookings
(6, 'DL222'),
-- Jennifer Cortez bookings
(7, 'DL222'),
-- Christian Janco bookings
(8, 'DL222');

-- ================================================================
-- Verification Queries
-- ================================================================

-- Recreate original view
SELECT
    c.customer_name,
    c.status AS customer_status,
    f.flight_number,
    a.aircraft_name AS aircraft,
    a.total_seats AS total_aircraft_seats,
    f.mileage AS flight_mileage,
    c.total_mileage AS total_customer_mileage
FROM bookings b
JOIN customers c ON b.customer_id = c.customer_id
JOIN flights f ON b.flight_number = f.flight_number
JOIN aircrafts a ON f.aircraft_id = a.aircraft_id
ORDER BY b.booking_id;

-- Summary statistics
SELECT
    COUNT(DISTINCT customer_id) as total_customers,
    COUNT(DISTINCT flight_number) as total_flights,
    COUNT(DISTINCT aircraft_id) as total_aircrafts,
    COUNT(*) as total_bookings
FROM (
    SELECT DISTINCT c.customer_id, f.flight_number, f.aircraft_id
    FROM bookings b
    JOIN customers c ON b.customer_id = c.customer_id
    JOIN flights f ON b.flight_number = f.flight_number
) AS summary;

