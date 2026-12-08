CREATE DATABASE TheatreDB;
use TheatreDB;
CREATE TABLE movie_bookings (
    booking_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    movie_name VARCHAR(50),
    theatre_name VARCHAR(50),
    tickets INT CHECK (tickets > 0),
    ticket_price DECIMAL(10,2) CHECK (ticket_price > 0),
    booking_date DATE
);
INSERT INTO movie_bookings VALUES
(1, 'Aditya', 'Avengers Doomsday', 'PVR Cinemas', 10, 200, '2025-01-10'),
(2, 'Preetha', 'AOT', 'INOX', 15, 180, '2025-01-12'),
(3, 'Karthik', 'Dune', 'PVR Cinemas', 15, 200, '2025-02-05'),
(4, 'Dhaya', 'Jailer', 'AGS Cinemas', 12, 150, '2025-02-15'),
(5, 'Raju', 'Leo', 'INOX', 10, 180, '2025-03-10'),
(6, 'Sadhya', 'Jailer 2', 'AGS Cinemas', 15, 150, '2025-03-20');
SELECT* FROM movie_bookings;
SELECT UPPER(movie_name) AS Movie_Name FROM movie_bookings;
SELECT booking_id, movie_name,YEAR(booking_date) AS Booking_Year FROM movie_bookings;
SELECT movie_name,SUM(tickets * ticket_price) AS Total_Revenue FROM movie_bookings GROUP BY movie_name;
SELECT theatre_name, SUM(tickets) AS Total_Tickets FROM movie_bookings GROUP BY theatre_name;
SELECT movie_name,SUM(tickets) AS Total_Tickets FROM movie_bookings GROUP BY movie_name HAVING SUM(tickets) > 20;
SELECT theatre_name,SUM(tickets * ticket_price) AS Total_Revenue FROM movie_bookings GROUP BY theatre_name ORDER BY Total_Revenue DESC LIMIT 1;
SELECT* FROM movie_bookings WHERE customer_name LIKE '%a%';