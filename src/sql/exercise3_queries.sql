-- ============================================
-- EXERCISE 3: SQL QUERIES
-- ============================================

-- 1. Total number of flights
SELECT COUNT(DISTINCT flight_number) AS total_flights FROM flights;

-- 2. Average flight distance
SELECT AVG(mileage) AS average_distance FROM flights;

-- 3. Average seats per aircraft
SELECT AVG(total_seats) AS average_seats FROM aircrafts;

-- 4. Avg miles by customer status
SELECT customer_status, AVG(total_mileage) AS avg_mileage 
FROM customers GROUP BY customer_status;

-- 5. Max miles by customer status
SELECT customer_status, MAX(total_mileage) AS max_mileage 
FROM customers GROUP BY customer_status;

-- 6. Boeing aircrafts count
SELECT COUNT(*) AS boeing_count FROM aircrafts 
WHERE aircraft_name LIKE '%Boeing%';

-- 7. Flights 300-2000 miles
SELECT * FROM flights WHERE mileage BETWEEN 300 AND 2000;

-- 8. Avg flight distance by customer status
SELECT c.customer_status, AVG(f.mileage) AS avg_distance
FROM bookings b
JOIN customers c ON b.customer_id = c.customer_id
JOIN flights f ON b.flight_id = f.flight_id
GROUP BY c.customer_status;

-- 9. Most booked aircraft by Gold members
SELECT a.aircraft_name, COUNT(*) AS bookings
FROM bookings b
JOIN customers c ON b.customer_id = c.customer_id
JOIN flights f ON b.flight_id = f.flight_id
JOIN aircrafts a ON f.aircraft_id = a.aircraft_id
WHERE c.customer_status = 'Gold'
GROUP BY a.aircraft_name
ORDER BY bookings DESC
LIMIT 1;
