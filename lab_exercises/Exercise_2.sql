-- 1. WIPE THE OLD TABLES (Must  be in this order due to foreign keys)
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS flights;
DROP TABLE IF EXISTS aircrafts;
DROP TABLE IF EXISTS customers;

-- 2. CREATE ADJUSTED TABLES
CREATE TABLE customers(
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(1000) NOT NULL,
status  VARCHAR(100) NOT NULL,
total_mileage INT NOT NULL
);

CREATE TABLE aircrafts(
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
total_seats  INT NOT NULL
);

CREATE TABLE flights(
id INT AUTO_INCREMENT PRIMARY KEY,
flight_number VARCHAR(100) NOT NULL,
mileage INT NOT NULL,
aircraft_id INT NOT NULL,
FOREIGN KEY (aircraft_id) REFERENCES aircrafts(id)
);

CREATE TABLE bookings (
booking_id INT AUTO_INCREMENT PRIMARY KEY,
customer_id INT NOT NULL,
flight_number VARCHAR(100) NOT NULL,
FOREIGN KEY (customer_id) REFERENCES customers(id)
);



-- 3. INSERT ADJUSTE DATA
INSERT INTO aircrafts (name, total_seats) VALUES
('Boeing 747', 400),
('Airbus A330', 236),
('Boeing 777', 264);

INSERT INTO customers (name, status, total_mileage) VALUES
('Agustine Riviera', 'Silver', 115235) ,
('Alaina Sepulvida', 'None', 6008),
('Tom Jones', 'Gold', 205767),
('Sam Rio', 'None', 2653),
('Jessica James', 'Silver', 127656),
('Ana Janco', 'Silver', 136773),
('Jennifer Cortez', 'Gold', 300582),
('Christian Janco', 'Silver', 14642);

INSERT  INTO flights (flight_number , mileage, aircraft_id) VALUES
('DL143', 135, 1),
('DL122', 4370, 2),
('DL53', 2078, 3),
('DL222', 1765, 3),
('DL37', 531, 1);

INSERT INTO bookings (customer_id,flight_number) VALUES
(1, 'DL143'), (1, 'DL122'), (2, 'DL122'), (1, 'DL143'), 
(3, 'DL122'), (3, 'DL53'), (1, 'DL143'), (4, 'DL143'), 
(1, 'DL143'), (3, 'DL222'),  (5, 'DL143'), (4, 'DL143'), 
(6, 'DL222'), (7, 'DL222'), (5, 'DL122'), (4, 'DL37'), (8, 'DL222');