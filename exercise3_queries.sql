-- ================================================================
-- Exercise 3: Write SQL Queries on the Airline Database
-- ================================================================
-- Prerequisites: Run exercise2_airline_database.sql first to create
-- the schema and insert the sample data.
-- ================================================================

-- ================================================================
-- Query 1: Total number of flights
-- ================================================================
SELECT COUNT(DISTINCT flight_number) AS total_flights
FROM flights;
-- Expected result: 5


-- ================================================================
-- Query 2: Average flight distance
-- ================================================================
SELECT AVG(mileage) AS average_flight_distance
FROM flights;
-- Expected result: 1775.8


-- ================================================================
-- Query 3: Average number of seats per aircraft
-- ================================================================
SELECT AVG(total_seats) AS average_seats
FROM aircrafts;
-- Expected result: 300


-- ================================================================
-- Query 4: Average miles flown by customers, grouped by status
-- ================================================================
SELECT
    status,
    AVG(total_mileage) AS average_mileage
FROM customers
GROUP BY status
ORDER BY average_mileage DESC;
-- Expected results:
-- Gold: 253174.5
-- Silver: 98576.5
-- None: 4330.5


-- ================================================================
-- Query 5: Max miles flown by customers, grouped by status
-- ================================================================
SELECT
    status,
    MAX(total_mileage) AS max_mileage
FROM customers
GROUP BY status
ORDER BY max_mileage DESC;
-- Expected results:
-- Gold: 300582
-- Silver: 136773
-- None: 6008


-- ================================================================
-- Query 6: Number of aircrafts with "Boeing" in their name
-- ================================================================
SELECT COUNT(*) AS boeing_count
FROM aircrafts
WHERE aircraft_name LIKE '%Boeing%';
-- Expected result: 2


-- ================================================================
-- Query 7: Flights with distance between 300 and 2000 miles
-- ================================================================
SELECT
    flight_number,
    aircraft_id,
    mileage
FROM flights
WHERE mileage BETWEEN 300 AND 2000
ORDER BY mileage;
-- Expected results: DL143 (135), DL37 (531), DL222 (1765)


-- ================================================================
-- Query 8: Average flight distance booked, grouped by customer status
-- ================================================================
SELECT
    c.status,
    AVG(f.mileage) AS average_booked_distance
FROM bookings b
JOIN customers c ON b.customer_id = c.customer_id
JOIN flights f ON b.flight_number = f.flight_number
GROUP BY c.status
ORDER BY average_booked_distance DESC;
-- This shows the average distance of flights actually booked by customers
-- grouped by their status level


-- ================================================================
-- Query 9: Most booked aircraft among Gold status members
-- ================================================================
SELECT
    a.aircraft_name,
    COUNT(*) AS total_bookings
FROM bookings b
JOIN customers c ON b.customer_id = c.customer_id
JOIN flights f ON b.flight_number = f.flight_number
JOIN aircrafts a ON f.aircraft_id = a.aircraft_id
WHERE c.status = 'Gold'
GROUP BY a.aircraft_name
ORDER BY total_bookings DESC
LIMIT 1;
-- Expected result: Boeing 777 (most popular among Gold members)


-- ================================================================
-- BONUS QUERIES: Additional useful analytics
-- ================================================================

-- Total bookings per customer
SELECT
    c.customer_name,
    c.status,
    COUNT(*) AS total_bookings,
    c.total_mileage
FROM bookings b
JOIN customers c ON b.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name, c.status, c.total_mileage
ORDER BY total_bookings DESC;

-- Most popular flights (by number of bookings)
SELECT
    f.flight_number,
    a.aircraft_name,
    f.mileage,
    COUNT(*) AS total_bookings
FROM bookings b
JOIN flights f ON b.flight_number = f.flight_number
JOIN aircrafts a ON f.aircraft_id = a.aircraft_id
GROUP BY f.flight_number, a.aircraft_name, f.mileage
ORDER BY total_bookings DESC;

-- Aircraft utilization (bookings per aircraft type)
SELECT
    a.aircraft_name,
    a.total_seats,
    COUNT(*) AS total_bookings,
    ROUND(COUNT(*) * 100.0 / a.total_seats, 2) AS utilization_percentage
FROM bookings b
JOIN flights f ON b.flight_number = f.flight_number
JOIN aircrafts a ON f.aircraft_id = a.aircraft_id
GROUP BY a.aircraft_id, a.aircraft_name, a.total_seats
ORDER BY total_bookings DESC;

-- Customer status distribution
SELECT
    status,
    COUNT(*) AS customer_count,
    ROUND(AVG(total_mileage), 2) AS avg_mileage,
    SUM(total_mileage) AS total_mileage_all
FROM customers
GROUP BY status
ORDER BY avg_mileage DESC;

-- Flights by distance range
SELECT
    CASE
        WHEN mileage < 500 THEN 'Short (< 500 miles)'
        WHEN mileage BETWEEN 500 AND 2000 THEN 'Medium (500-2000 miles)'
        ELSE 'Long (> 2000 miles)'
    END AS distance_category,
    COUNT(*) AS flight_count,
    AVG(mileage) AS avg_mileage
FROM flights
GROUP BY distance_category
ORDER BY avg_mileage;

