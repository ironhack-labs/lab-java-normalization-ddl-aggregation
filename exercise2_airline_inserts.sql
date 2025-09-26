-- Insert Customers
INSERT INTO customers (id, name, status, total_mileage) VALUES
(1, 'Agustine Riviera', 'Silver', 115235),
(2, 'Alaina Sepulvida', 'None', 6008),
(3, 'Tom Jones', 'Gold', 205767),
(4, 'Sam Rio', 'None', 2653),
(5, 'Jessica James', 'Silver', 127656),
(6, 'Ana Janco', 'Silver', 136773),
(7, 'Jennifer Cortez', 'Gold', 300582),
(8, 'Christian Janco', 'Silver', 14642);

-- Insert Aircrafts
INSERT INTO aircrafts (id, name, total_seats) VALUES
(1, 'Boeing 747', 400),
(2, 'Airbus A330', 236),
(3, 'Boeing 777', 264);

-- Insert Flights
INSERT INTO flights (flight_number, aircraft_id, mileage) VALUES
('DL143', 1, 135),
('DL122', 2, 4370),
('DL53', 3, 2078),
('DL222', 3, 1765),
('DL37', 1, 531);

-- Insert Bookings
INSERT INTO bookings (id, customer_id, flight_number) VALUES
(1, 1, 'DL143'),
(2, 2, 'DL122'),
(3, 1, 'DL143'),
(4, 3, 'DL122'),
(5, 3, 'DL53'),
(6, 1, 'DL143'),
(7, 4, 'DL143'),
(8, 1, 'DL143'),
(9, 5, 'DL143'),
(10, 4, 'DL143'),
(11, 6, 'DL222'),
(12, 7, 'DL222'),
(13, 5, 'DL122'),
(14, 4, 'DL37'),
(15, 8, 'DL222');
