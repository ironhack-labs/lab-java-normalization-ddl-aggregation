CREATE DATABASE masterpiece;
CREATE DATABASE airline;

# ---------------------------------------

USE masterpiece;

CREATE TABLE author (
    id INTEGER NOT NULL AUTO_INCREMENT,
    full_name VARCHAR(255),
    PRIMARY KEY (id)
);

CREATE TABLE book (
    book_code INTEGER NOT NULL AUTO_INCREMENT,
    title VARCHAR(255),
    word_count INTEGER,
    views INTEGER,
    author_id INTEGER,
    PRIMARY KEY (book_code),
    FOREIGN KEY (author_id) REFERENCES author(id)
);

INSERT INTO author (full_name) VALUES
                        ('Maria Charlotte'),
                        ('Juan Perez'),
                        ('Gemma Alcocer');

INSERT INTO book (title, word_count, views, author_id) VALUES ('Best Paint Colors', 814, 14, 1),
                                                              ('Small Space Decorating Tips', 1146, 221, 2),
                                                              ('Hot Accessories', 986, 105, 1),
                                                              ('Mixing Textures', 765, 22, 1),
                                                              ('Kitchen Refresh', 1242, 307, 2),
                                                              ('Homemade Art Hacks', 1002, 193, 1),
                                                              ('Refinishing Wood Floors', 1571, 7542, 3);

# ---------------------------------------

USE airline;

CREATE TABLE customers (
    customer_id INTEGER NOT NULL AUTO_INCREMENT,
    name VARCHAR(225),
    status VARCHAR(255),
    total_mileage VARCHAR(255),
    PRIMARY KEY (customer_id)
);

CREATE TABLE flights (
    flight_id INTEGER NOT NULL AUTO_INCREMENT,
    flight_number VARCHAR(10),
    mileage INTEGER,
    PRIMARY KEY (flight_id)
);

CREATE TABLE aircrafts (
    registration_n INTEGER NOT NULL AUTO_INCREMENT,
    name VARCHAR(255),
    seats INTEGER,
    flight_id INTEGER,
    PRIMARY KEY (registration_n),
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id)
);

CREATE TABLE bookings (
    booking_n VARCHAR(20),
    customer_id INTEGER,
    flight_id INTEGER,
    PRIMARY KEY (booking_n),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id)
);

INSERT INTO flights (flight_number, mileage) VALUES
                                                 ('DL143', 135),
                                                 ('DL122', 4370),
                                                 ('DL53', 2078),
                                                 ('DL222', 1765),
                                                 ('DL37', 531);

INSERT INTO aircrafts (name, seats, flight_id) VALUES
                                                   ('Boeing 747', 400, 1),
                                                   ('Airbus A330', 236, 2),
                                                   ('Boeing 777', 264, 3),
                                                   ('Boeing 777', 264, 4),
                                                   ('Boeing 747', 400, 5);

INSERT INTO customers (name, status, total_mileage) VALUES
                                                        ('Agustine Riviera', 'Silver', 115235),
                                                        ('Alaina Sepulvida', 'None', 6008),
                                                        ('Tom Jones', 'Gold', 205767),
                                                        ('Sam Rio', 'None', 2653),
                                                        ('Jessica James', 'Silver', 127656),
                                                        ('Ana Janco', 'Silver', 136773),
                                                        ('Jennifer Cortez', 'Gold', 300582),
                                                        ('Christian Janco', 'Silver', 14642);

INSERT INTO bookings (booking_n, customer_id, flight_id) VALUES
                                                             ('B1', 1, 1),
                                                             ('B2', 1, 2),
                                                             ('B3', 2, 2),
                                                             ('B4', 3, 2),
                                                             ('B5', 3, 3),
                                                             ('B6', 3, 4),
                                                             ('B7', 4, 1),
                                                             ('B8', 4, 5),
                                                             ('B9', 5, 1),
                                                             ('B10', 5, 2),
                                                             ('B11', 6, 4),
                                                             ('B12', 7, 4),
                                                             ('B13', 8, 4);

# Total number of flights
SELECT COUNT(DISTINCT flight_number) FROM flights;

# Average flight distance
SELECT AVG(mileage) FROM flights;

# Average number of seats per aircraft
SELECT AVG(seats) FROM aircrafts;

# Average miles flown by customers, grouped by status
SELECT status, AVG(total_mileage) AS average_mileage
FROM customers GROUP BY status;

# Max miles flown by customers, grouped by status
SELECT status, MAX(total_mileage) AS max_miles
FROM customers GROUP BY status;

# Number of aircrafts with "Boeing" in their name
SELECT COUNT(*) FROM aircrafts WHERE name LIKE '%Boeing%';

# Flights with distance between 300 and 2000 miles
SELECT * FROM flights WHERE mileage BETWEEN 300 AND 2000;

# Average flight distance booked, grouped by customer status
SELECT c.status, AVG(f.mileage)
FROM bookings b
         JOIN customers c ON b.customer_id = c.customer_id
         JOIN flights f ON b.flight_id = f.flight_id
GROUP BY c.status;

# Most booked aircraft among Gold status members
SELECT a.name, COUNT(*) AS most_booked
FROM bookings b
         JOIN customers c ON b.customer_id = c.customer_id
         JOIN flights f ON b.flight_id = f.flight_id
         JOIN aircrafts a ON f.flight_id = a.registration_n
WHERE c.status = 'Gold'
GROUP BY a.name
ORDER BY most_booked DESC
LIMIT 1;
