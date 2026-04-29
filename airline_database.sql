DROP DATABASE IF EXISTS airline_lab;
CREATE DATABASE airline_lab;
USE airline_lab;

-- =====================================================
-- Exercise 2: Normalize an Airline Database
-- =====================================================

-- Functional dependencies:
-- Customer Name -> Customer Status, Total Customer Mileage
-- Aircraft -> Total Aircraft Seats
-- Flight Number -> Aircraft, Flight Mileage
-- Customer + Flight Number represents a booking

CREATE TABLE customers (
                           id INT NOT NULL AUTO_INCREMENT,
                           name VARCHAR(100) NOT NULL,
                           status VARCHAR(20) NOT NULL,
                           total_mileage INT NOT NULL,
                           PRIMARY KEY (id),
                           UNIQUE (name),
                           CHECK (status IN ('None', 'Silver', 'Gold')),
                           CHECK (total_mileage >= 0)
);

CREATE TABLE aircrafts (
                           id INT NOT NULL AUTO_INCREMENT,
                           name VARCHAR(100) NOT NULL,
                           total_seats INT NOT NULL,
                           PRIMARY KEY (id),
                           UNIQUE (name),
                           CHECK (total_seats > 0)
);

CREATE TABLE flights (
                         flight_number VARCHAR(10) NOT NULL,
                         aircraft_id INT NOT NULL,
                         mileage INT NOT NULL,
                         PRIMARY KEY (flight_number),
                         FOREIGN KEY (aircraft_id) REFERENCES aircrafts(id),
                         CHECK (mileage > 0)
);

CREATE TABLE bookings (
                          id INT NOT NULL AUTO_INCREMENT,
                          customer_id INT NOT NULL,
                          flight_number VARCHAR(10) NOT NULL,
                          PRIMARY KEY (id),
                          FOREIGN KEY (customer_id) REFERENCES customers(id),
                          FOREIGN KEY (flight_number) REFERENCES flights(flight_number)
);

-- Indexes for better JOIN and filtering performance
CREATE INDEX idx_customers_status ON customers(status);
CREATE INDEX idx_bookings_customer_id ON bookings(customer_id);
CREATE INDEX idx_bookings_flight_number ON bookings(flight_number);
CREATE INDEX idx_aircrafts_name ON aircrafts(name);

-- =====================================================
-- Insert sample data
-- =====================================================

INSERT INTO customers (name, status, total_mileage) VALUES
                                                        ('Agustine Riviera', 'Silver', 115235),
                                                        ('Alaina Sepulvida', 'None', 6008),
                                                        ('Tom Jones', 'Gold', 205767),
                                                        ('Sam Rio', 'None', 2653),
                                                        ('Jessica James', 'Silver', 127656),
                                                        ('Ana Janco', 'Silver', 136773),
                                                        ('Jennifer Cortez', 'Gold', 300582),
                                                        ('Christian Janco', 'Silver', 14642);

INSERT INTO aircrafts (name, total_seats) VALUES
                                              ('Boeing 747', 400),
                                              ('Airbus A330', 236),
                                              ('Boeing 777', 264);

INSERT INTO flights (flight_number, aircraft_id, mileage) VALUES
                                                              ('DL143', 1, 135),
                                                              ('DL122', 2, 4370),
                                                              ('DL53', 3, 2078),
                                                              ('DL222', 3, 1765),
                                                              ('DL37', 1, 531);

INSERT INTO bookings (customer_id, flight_number) VALUES
                                                      (1, 'DL143'),
                                                      (1, 'DL122'),
                                                      (2, 'DL122'),
                                                      (1, 'DL143'),
                                                      (3, 'DL122'),
                                                      (3, 'DL53'),
                                                      (1, 'DL143'),
                                                      (4, 'DL143'),
                                                      (1, 'DL143'),
                                                      (3, 'DL222'),
                                                      (5, 'DL143'),
                                                      (4, 'DL143'),
                                                      (6, 'DL222'),
                                                      (7, 'DL222'),
                                                      (5, 'DL122'),
                                                      (4, 'DL37'),
                                                      (8, 'DL222');

-- Test query: recreate the original raw dataset from the normalized schema
SELECT
    c.name AS customer_name,
    c.status AS customer_status,
    b.flight_number,
    a.name AS aircraft,
    a.total_seats AS total_aircraft_seats,
    f.mileage AS flight_mileage,
    c.total_mileage AS total_customer_mileage
FROM bookings b
         INNER JOIN customers c ON b.customer_id = c.id
         INNER JOIN flights f ON b.flight_number = f.flight_number
         INNER JOIN aircrafts a ON f.aircraft_id = a.id;