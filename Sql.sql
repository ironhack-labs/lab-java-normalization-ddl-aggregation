create schema week06;

use week06;

create table authors (
                         id int primary key,
                         name varchar(255)
);

create table articles (
                          id int primary key,
                          author_id int,
                          title varchar(255),
                          word_count int,
                          views int,
                          foreign key (author_id) references authors(id)
);

insert into authors (id, name) values
                                   (1, 'Maria Charlotte'),
                                   (2,'Juan Perez'),
                                   (3,'Gemma Alcocer');

insert into articles (id, author_id, title, word_count, views) VALUES
                                                                   (1, 1, 'Best Paint Colors', 814, 14),
                                                                   (2, 2, 'Small Space Decorating Tips', 1146, 221),
                                                                   (3, 1, 'Hot Accessories', 986, 105),
                                                                   (4, 1, 'Mixing Textures', 765, 22),
                                                                   (5, 2, 'Kitchen Refresh', 1242, 307),
                                                                   (6, 1, 'Homemade Art Hacks', 1002, 193),
                                                                   (7, 3, 'Refinishing Wood Floors', 1571, 7542);

-- Customers
CREATE TABLE Customers (
                           customer_id INT PRIMARY KEY,
                           customer_name VARCHAR(100) NOT NULL,
                           status VARCHAR(20) CHECK (status IN ('None','Silver','Gold')),
                           total_mileage INT CHECK (total_mileage >= 0)
);

-- Aircrafts
CREATE TABLE Aircrafts (
                           aircraft_id INT PRIMARY KEY,
                           model VARCHAR(50) NOT NULL,
                           total_seats INT CHECK (total_seats > 0)
);

-- Flights
CREATE TABLE Flights (
                         flight_id INT PRIMARY KEY,
                         flight_number VARCHAR(20) NOT NULL UNIQUE,
                         mileage INT CHECK (mileage > 0),
                         aircraft_id INT NOT NULL,
                         FOREIGN KEY (aircraft_id) REFERENCES Aircrafts(aircraft_id)
);

-- Bookings (junction table)
CREATE TABLE Bookings (
                          booking_id INT PRIMARY KEY,
                          customer_id INT NOT NULL,
                          flight_id INT NOT NULL,
                          FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
                          FOREIGN KEY (flight_id) REFERENCES Flights(flight_id),
                          UNIQUE(customer_id, flight_id)
);

-- Customers
INSERT INTO Customers (customer_id, customer_name, status, total_mileage) VALUES
                                                                              (1, 'Agustine Riviera', 'Silver', 115235),
                                                                              (2, 'Alaina Sepulvida', 'None', 6008),
                                                                              (3, 'Tom Jones', 'Gold', 205767),
                                                                              (4, 'Sam Rio', 'None', 2653),
                                                                              (5, 'Jessica James', 'Silver', 127656),
                                                                              (6, 'Ana Janco', 'Silver', 136773),
                                                                              (7, 'Jennifer Cortez', 'Gold', 300582),
                                                                              (8, 'Christian Janco', 'Silver', 14642);

-- Aircrafts
INSERT INTO Aircrafts (aircraft_id, model, total_seats) VALUES
                                                            (1, 'Boeing 747', 400),
                                                            (2, 'Airbus A330', 236),
                                                            (3, 'Boeing 777', 264);

-- Flights
INSERT INTO Flights (flight_id, flight_number, mileage, aircraft_id) VALUES
                                                                         (1, 'DL143', 135, 1),
                                                                         (2, 'DL122', 4370, 2),
                                                                         (3, 'DL53', 2078, 3),
                                                                         (4, 'DL222', 1765, 3),
                                                                         (5, 'DL37', 531, 1);

-- Bookings
INSERT INTO Bookings (booking_id, customer_id, flight_id) VALUES
                                                              (1, 1, 1),
                                                              (2, 1, 2),
                                                              (3, 2, 2),
                                                              (4, 3, 2),
                                                              (5, 3, 3),
                                                              (6, 3, 4),
                                                              (7, 4, 1),
                                                              (8, 4, 5),
                                                              (9, 5, 1),
                                                              (10, 5, 2),
                                                              (11, 6, 4),
                                                              (12, 7, 4),
                                                              (13, 8, 4);

SELECT COUNT(DISTINCT flight_number) AS total_flights
FROM Flights;

SELECT AVG(mileage) AS avg_flight_distance
FROM Flights;

SELECT AVG(total_seats) AS avg_aircraft_seats
FROM Aircrafts;

SELECT status, AVG(total_mileage) AS avg_customer_miles
FROM Customers
GROUP BY status;

SELECT status, MAX(total_mileage) AS max_customer_miles
FROM Customers
GROUP BY status;

SELECT COUNT(*) AS total_boeing_aircrafts
FROM Aircrafts
WHERE model LIKE '%Boeing%';

SELECT flight_number, mileage
FROM Flights
WHERE mileage BETWEEN 300 AND 2000;

SELECT c.status, AVG(f.mileage) AS avg_booked_distance
FROM Bookings b
         JOIN Customers c ON b.customer_id = c.customer_id
         JOIN Flights f ON b.flight_id = f.flight_id
GROUP BY c.status;

SELECT a.model, COUNT(*) AS total_bookings
FROM Bookings b
         JOIN Customers c ON b.customer_id = c.customer_id
         JOIN Flights f ON b.flight_id = f.flight_id
         JOIN Aircrafts a ON f.aircraft_id = a.aircraft_id
WHERE c.status = 'Gold'
GROUP BY a.model
ORDER BY total_bookings DESC
    LIMIT 1;

CREATE INDEX idx_customers_status ON Customers(status);
CREATE INDEX idx_flights_number ON Flights(flight_number);
CREATE INDEX idx_aircrafts_model ON Aircrafts(model);
CREATE INDEX idx_bookings_customer ON Bookings(customer_id);
CREATE INDEX idx_bookings_flight ON Bookings(flight_id);
