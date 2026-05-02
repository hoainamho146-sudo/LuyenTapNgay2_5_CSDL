CREATE DATABASE CineMagic;

USE CineMagic;

CREATE TABLE movies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_minutes INT NOT NULL,
    age_restriction INT DEFAULT 0,
    CHECK (age_restriction IN (0, 13, 16, 18))
);

CREATE TABLE rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    max_seats INT NOT NULL,
    status VARCHAR(20) DEFAULT 'active',
    CHECK (status IN ('active', 'maintenance'))
);

CREATE TABLE showtimes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT,
    room_id INT,
    show_time DATETIME NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL,
    CHECK (ticket_price >= 0),
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    showtime_id INT,
    customer_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);

INSERT INTO movies (title, duration_minutes, age_restriction)
VALUES
('Avengers: Secret Wars', 150, 13),
('Dune: Part Two', 165, 13),
('Godzilla x Kong: The New Empire', 130, 13),
('Deadpool 3', 120, 18);

INSERT INTO rooms (name, max_seats, status)
VALUES
('Room 1', 100, 'active'),
('Room 2', 80, 'active'),
('Room 3', 60, 'maintenance');

INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price)
VALUES
(1, 1, '2026-05-01 18:00:00', 90000),
(2, 1, '2026-05-01 21:00:00', 100000),
(3, 2, '2026-05-01 19:00:00', 85000),
(4, 2, '2026-05-01 22:00:00', 110000),
(1, 2, '2026-05-02 17:00:00', 95000);

INSERT INTO bookings (showtime_id, customer_name, phone)
VALUES
(1, 'Nguyen Van A', '0901000001'),
(1, 'Tran Thi B', '0901000002'),
(2, 'Le Van C', '0901000003'),
(2, 'Pham Thi D', '0901000004'),
(3, 'Hoang Van E', '0901000005'),
(3, 'Do Thi F', '0901000006'),
(4, 'Nguyen Van G', '0901000007'),
(4, 'Tran Van H', '0901000008'),
(5, 'Le Thi I', '0901000009'),
(5, 'Pham Van K', '0901000010');

SET SQL_SAFE_UPDATES = 0;

UPDATE rooms
SET status = 'maintenance'
WHERE id = 1;

UPDATE showtimes
SET room_id = 2
WHERE room_id = 1;

DELETE FROM bookings
WHERE phone = '0987654321';

SET SQL_SAFE_UPDATES = 1;

DELETE FROM bookings
WHERE showtime_id IN (
    SELECT id FROM showtimes WHERE movie_id = 3
);
DELETE FROM showtimes
WHERE movie_id = 3;
DELETE FROM movies
WHERE id = 3;