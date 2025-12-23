

CREATE TABLE users (
  user_id INTEGER PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(150) UNIQUE,
  password VARCHAR(255) NOT NULL,
  phone VARCHAR(20),
  role VARCHAR(20) NOT NULL CHECK (role IN ('Admin', 'Customer'))
);
  
INSERT INTO users (user_id, name, email, password, phone, role)
VALUES
(1, 'Alice', 'alice@example.com', 'alice123', '1234567890', 'Customer'),
(2, 'Bob', 'bob@example.com', 'bob123', '0987654321', 'Admin'),
(3, 'Charlie', 'charlie@example.com', 'charlie123', '1122334455', 'Customer');


CREATE TABLE vehicles (
  vehicle_id INTEGER PRIMARY KEY,
  name VARCHAR(100),
  type VARCHAR(20),
  model INTEGER,
  registration_number VARCHAR(20) UNIQUE,
  rental_price INTEGER,
  status VARCHAR(20)
);


INSERT INTO vehicles (
  vehicle_id,
  name,
  type,
  model,
  registration_number,
  rental_price,
  status
)
VALUES
(1, 'Toyota Corolla', 'car', 2022, 'ABC-123', 50, 'available'),
(2, 'Honda Civic', 'car', 2021, 'DEF-456', 60, 'rented'),
(3, 'Yamaha R15', 'bike', 2023, 'GHI-789', 30, 'available'),
(4, 'Ford F-150', 'truck', 2020, 'JKL-012', 100, 'maintenance');

CREATE TABLE bookings (
  booking_id INTEGER PRIMARY KEY,
  user_id INTEGER REFERENCES users(user_id),
  vehicle_id INTEGER REFERENCES vehicles(vehicle_id),
  start_date DATE,
  end_date DATE,
  status VARCHAR(20),
  total_cost INTEGER
);

INSERT INTO bookings (
  booking_id,
  user_id,
  vehicle_id,
  start_date,
  end_date,
  status,
  total_cost
)
VALUES
(1, 1, 2, '2023-10-01', '2023-10-05', 'completed', 240),
(2, 1, 2, '2023-11-01', '2023-11-03', 'completed', 120),
(3, 3, 2, '2023-12-01', '2023-12-02', 'confirmed', 60),
(4, 1, 1, '2023-12-10', '2023-12-12', 'pending', 100);
