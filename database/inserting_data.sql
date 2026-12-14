INSERT INTO users (name,email,password,phone)
VALUES
('Rahul Sharma', 'rahul@gmail.com','demo_hash_rahul','9876543210'),
('Priya Patil' , 'priya@gmail.com', 'demo_hash_priya', '9876543211');

select * from users;

insert into stations (station_name, station_code, city, state)
VALUES 
('Mumbai Central', 'MMCT','Mumbai','Maharashtra'),
('Pune Junction', "PUNE",'Pune','Maharashtra'),
('New Delhi', 'NDLS' , 'New Delhi' , 'Delhi'),
('Ahmedabad Junction', 'ADI', 'Ahmedabad', 'Gujrat');

select * from stations;

INSERT INTO trains (train_number, train_name, train_type, total_seats)
VALUES
('12951', 'Mumbai Rajdhani', 'Express', 800),
('12127', 'Intercity Express', 'Superfast', 600),
('19019', 'Dehradun Express', 'Express', 700);

INSERT INTO train_routes
(train_id, station_id, stop_number, arrival_time, departure_time, day_number)
VALUES
(1, 1, 1, NULL, '16:35:00', 1),
(1, 3, 2, '08:30:00', NULL, 2),

(2, 1, 1, NULL, '06:00:00', 1),
(2, 2, 2, '09:25:00', NULL, 1),

(3, 4, 1, NULL, '18:00:00', 1),
(3, 3, 2, '10:00:00', NULL, 2);

INSERT INTO bookings
(user_id, train_id, journey_date, source_station_id,
 destination_station_id, total_passengers, total_amount, booking_status)
VALUES
(1, 1, '2026-12-15', 1, 3, 2, 1200.00, 'CONFIRMED'),
(2, 2, '2026-12-16', 1, 2, 1, 450.00, 'CONFIRMED');

INSERT INTO passengers
(booking_id, passenger_name, age, gender, seat_number, berth_preference)
VALUES
(1, 'Rahul Sharma', 25, 'Male', 'A1-10', 'LOWER'),
(1, 'Priya Sharma', 23, 'Female', 'A1-11', 'UPPER'),
(2, 'Amit Patil', 30, 'Male', NULL, 'WINDOW');

SELECT * FROM trains;
SELECT * FROM train_routes;
SELECT * FROM bookings;
SELECT * FROM passengers;
