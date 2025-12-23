-- Query 1: JOIN
SELECT
  b.booking_id,
  u.name AS customer_name,
  v.name AS vehicle_name,
  b.start_date,
  b.end_date,
  b.status,
  b.total_cost
FROM bookings b
INNER JOIN users u
  ON b.user_id = u.user_id
INNER JOIN vehicles v
  ON b.vehicle_id = v.vehicle_id;SELECT ...

-- Query 2: NOT EXISTS
SELECT
  v.vehicle_id,
  v.name,
  v.type,
  v.registration_number,
  v.status
FROM vehicles v
WHERE NOT EXISTS (
  SELECT 1
  FROM bookings b
  WHERE b.vehicle_id = v.vehicle_id
);

-- Query 3: WHERE
-- Retrieve all available vehicles of a specific type
SELECT ...

-- Query 4: GROUP BY and HAVING
-- Find vehicles with more than 2 bookings
SELECT ...
