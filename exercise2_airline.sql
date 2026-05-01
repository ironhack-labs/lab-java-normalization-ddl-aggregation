USE blog_bd;

CREATE TABLE  customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    status VARCHAR(50) NOT NULL CHECK (status IN ('None', 'Silver', 'Gold')),
    total_mileage INT CHECK ( total_mileage >= 0 )
);

CREATE TABLE aircraft (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    total_seats INT NOT NULL CHECK (total_seats > 0)
);

CREATE TABLE flights (
     flight_number VARCHAR(10) PRIMARY KEY,
     mileage INT NOT NULL CHECK (mileage > 0),
     aircraft_id INT NOT NULL,

     CONSTRAINT fk_flights_aircraft
    FOREIGN KEY (aircraft_id)
    REFERENCES aircraft(id)
);

CREATE TABLE bookings (
    customer_id INT,
    flight_number VARCHAR(10),
    PRIMARY KEY (customer_id, flight_number),

    CONSTRAINT fk_bookings_customer
    FOREIGN KEY (customer_id)
    REFERENCES customers(id),

    CONSTRAINT fk_bookings_flight
    FOREIGN KEY (flight_number)
    REFERENCES flights(flight_number)
);

INSERT INTO customers (name, status, total_mileage)
VALUES
    ('Agustine Riviera', 'Silver', 115235),
    ('Alaina Sepulvida', 'None', 6008),
    ('Tom Jones', 'Gold', 205767),
    ('Sam Rio', 'None', 2653),
    ('Jessica James', 'Silver', 127656),
    ('Ana Janco', 'Silver', 136773),
    ('Jennifer Cortez', 'Gold', 300582),
    ('Christian Janco', 'Silver', 14642);

INSERT INTO aircraft (name, total_seats)
VALUES
    ('Boeing 747', 400),
    ('Airbus A330', 236),
    ('Boeing 777', 264);

INSERT INTO flights (flight_number, mileage, aircraft_id)
VALUES
    ('DL143', 135, 1),
    ('DL122', 4370, 2),
    ('DL53', 2078, 3),
    ('DL222', 1765, 3),
    ('DL37', 531, 1);

INSERT INTO bookings (customer_id, flight_number)
VALUES
    (1, 'DL143'),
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

