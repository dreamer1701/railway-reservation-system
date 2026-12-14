CREATE TABLE users ( 
	user_id INT auto_increment primary key,
    name varchar(100) NOT NULL,
    email varchar(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    created_at timestamp default current_timestamp
    );
    show tables;
    
    create table stations(
		station_id INT auto_increment primary key,
        station_name VARCHAR(100) NOT NULL,
        station_code VARCHAR(10) unique NOT NULL,
        city varchar(100) NOT NULL,
        state VARCHAR(100) NOT NULL
        );
        
CREATE TABLE trains(
	train_id INT auto_increment primary key ,
    train_number VARCHAR(10) UNIQUE NOT NULL,
    train_name VARCHAR(100) NOT NULL,
    train_type VARCHAR (50) NOT NULL,
    total_seats INT NOT NULL
    );
    
CREATE TABLE train_routes(
	route_id INT AUTO_INCREMENT PRIMARY KEY,
    train_id INT NOT NULL,
    station_id INT NOT NULL,
    stop_number INT NOT NULL,
    arrival_time TIME,
    departure_time TIME,
    day_number INT NOT NULL,
    FOREIGN KEY (train_id) REFERENCES trains(train_id),
	FOREIGN KEY (station_id) REFERENCES stations(station_id)
    );
    
    CREATE TABLE bookings(
		booking_id INT PRIMARY KEY auto_increment,
        user_id INT NOT NULL,
        train_id INT NOT NULL,
        booking_date timestamp DEFAULT current_timestamp,
        journey_date DATE NOT NULL,
        source_station_id INT NOT NULL,
        destination_station_id  INT NOT NULL,
        total_passengers INT NOT NULL,
        total_amount DECIMAL(10,2) NOT NULL,
        booking_status VARCHAR(20) NOT NULL,
        foreign key (user_id) REFERENCES users(user_id),
        foreign key (train_id) REFERENCES trains(train_id),
        foreign key (source_station_id) references stations(station_id),
        foreign key (destination_station_id) references stations(station_id)
        );

create table passengers (
	passenger_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT NOT NULL,
    passenger_name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    gender varchar(10) NOT NULL,
    seat_number VARCHAR(10) ,
    berth_preference VARCHAR(20),
    foreign key (booking_id) REFERENCES bookings(booking_id)
    );

        