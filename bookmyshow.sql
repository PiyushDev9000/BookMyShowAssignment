-- ============================================================
-- BookMyShow Database Assignment
-- Tables follow 1NF, 2NF, 3NF, and BCNF
-- ============================================================

-- ============================================================
-- P1: CREATE TABLE QUERIES
-- Order: Parent tables first, child tables last
-- ============================================================

CREATE TABLE Cinema (
    cinema_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE Auditorium (
    audi_id INT AUTO_INCREMENT PRIMARY KEY,
    cinema_id INT NOT NULL,
    no_of_seats INT NOT NULL,
    format ENUM('2D', '3D', 'IMAX', '4DX') NOT NULL,
    FOREIGN KEY (cinema_id) REFERENCES Cinema(cinema_id)
);

CREATE TABLE Movie (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    duration INT NOT NULL COMMENT 'Duration in minutes',
    rating ENUM('U', 'UA', 'A', 'R') NOT NULL
);

CREATE TABLE `Show` (
    show_id INT AUTO_INCREMENT PRIMARY KEY,
    audi_id INT NOT NULL,
    movie_id INT NOT NULL,
    show_date DATE NOT NULL,
    show_time TIME NOT NULL,
    language VARCHAR(50) NOT NULL,
    FOREIGN KEY (audi_id) REFERENCES Auditorium(audi_id),
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id)
);

CREATE TABLE User (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    mobile VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Booking (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    show_id INT NOT NULL,
    no_of_seats INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    status ENUM('BOOKED', 'CANCELLED') NOT NULL DEFAULT 'BOOKED',
    FOREIGN KEY (user_id) REFERENCES User(user_id),
    FOREIGN KEY (show_id) REFERENCES `Show`(show_id)
);


-- ============================================================
-- SAMPLE INSERT QUERIES
-- ============================================================

-- Cinema
INSERT INTO Cinema (name) VALUES
('PVR Nexus'),
('INOX Lido'),
('Cinepolis Forum');

-- Auditorium
INSERT INTO Auditorium (cinema_id, no_of_seats, format) VALUES
(1, 150, '2D'),   -- PVR Nexus Audi 1
(1, 120, '2D'),   -- PVR Nexus Audi 2
(1, 100, '3D'),   -- PVR Nexus Audi 3
(2, 180, '2D'),   -- INOX Audi 1
(2, 90,  '3D');   -- INOX Audi 2

-- Movie
INSERT INTO Movie (name, duration, rating) VALUES
('Dasara', 178, 'A'),
('Kisi Ka Bhai Kisi Ki Jaan', 146, 'UA'),
('Tu Jhoothi Main Makkaar', 158, 'UA'),
('Avatar: The Way of Water', 192, 'UA');

-- Show
INSERT INTO `Show` (audi_id, movie_id, show_date, show_time, language) VALUES
(1, 1, '2023-04-25', '12:15:00', 'Telugu'),   -- Dasara at PVR Nexus Audi 1
(2, 2, '2023-04-25', '01:00:00', 'Hindi'),    -- Kisi Ka Bhai at PVR Nexus Audi 2
(2, 2, '2023-04-25', '04:15:00', 'Hindi'),    -- Kisi Ka Bhai at PVR Nexus Audi 2
(2, 2, '2023-04-25', '08:20:00', 'Hindi'),    -- Kisi Ka Bhai at PVR Nexus Audi 2
(1, 3, '2023-04-25', '01:15:00', 'Hindi'),    -- Tu Jhoothi at PVR Nexus Audi 1
(3, 4, '2023-04-25', '01:20:00', 'English'),  -- Avatar at PVR Nexus Audi 3
(4, 1, '2023-04-25', '02:00:00', 'Telugu'),   -- Dasara at INOX Audi 1
(5, 4, '2023-04-25', '03:00:00', 'English');  -- Avatar at INOX Audi 2

-- User
INSERT INTO User (name, age, mobile) VALUES
('Piyush Sharma', 22, '9876543210'),
('Rahul Verma', 25, '9123456780'),
('Priya Singh', 28, '9988776655');

-- Booking
INSERT INTO Booking (user_id, show_id, no_of_seats, price, status) VALUES
(1, 1, 2, 500.00, 'BOOKED'),
(2, 2, 3, 750.00, 'BOOKED'),
(3, 6, 1, 350.00, 'CANCELLED'),
(1, 5, 2, 400.00, 'BOOKED');


-- ============================================================
-- P2: List all shows on a given date at a given theatre
--     along with their respective show timings
-- ============================================================

SELECT
    m.name         AS movie_name,
    m.rating       AS movie_rating,
    s.language     AS language,
    a.format       AS format,
    s.show_date    AS show_date,
    s.show_time    AS show_time,
    a.audi_id      AS auditorium
FROM `Show` s
JOIN Auditorium a  ON s.audi_id   = a.audi_id
JOIN Cinema c      ON a.cinema_id = c.cinema_id
JOIN Movie m       ON s.movie_id  = m.movie_id
WHERE
    c.name      = 'PVR Nexus'
    AND s.show_date = '2023-04-25'
ORDER BY
    s.show_time;
