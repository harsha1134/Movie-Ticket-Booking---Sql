--Retrieve all bookings made in the last 7 days.	
SELECT * FROM Bookings 
WHERE BookingDate >= DATEADD(DAY, -7, GETDATE());
--Find the total revenue for each movie.	
SELECT m.Title, 
SUM(b.AmountPaid) AS TotalRevenue 
FROM Movies m JOIN Bookings b ON m.MovieID = b.MovieID 
GROUP BY m.Title 
ORDER BY TotalRevenue DESC;
--Find all movies booked by a specific user (replace UserID with actual ID).	
SELECT m.Title, b.BookingDate 
FROM Movies m JOIN Bookings b ON m.MovieID = b.MovieID 
WHERE b.UserID = 101;
--Count the number of bookings per day for the last month.	
SELECT CAST(BookingDate AS DATE) AS BookingDay, 
COUNT(*) AS TotalBookings FROM Bookings 
WHERE BookingDate >= DATEADD(MONTH, -1, GETDATE()) 
GROUP BY CAST(BookingDate AS DATE) ORDER BY BookingDay DESC;
--Find movies that have never been booked.	
SELECT m.Title FROM Movies m LEFT JOIN Bookings b ON m.MovieID = b.MovieID 
WHERE b.BookingID IS NULL;
--List users who have booked tickets for a specific movie (replace MovieID).	
SELECT u.Name, u.Email, b.BookingDate 
FROM Users u JOIN Bookings b ON u.UserID = b.UserID 
WHERE b.MovieID = 205;
--Find theaters with the highest average seating capacity.	
SELECT t.Name, AVG(s.SeatingCapacity) AS AvgCapacity 
FROM Theaters t JOIN Screens s ON t.TheaterID = s.TheaterID 
GROUP BY t.Name ORDER BY AvgCapacity DESC;
--List all movies and categorize them based on ratings.	
SELECT Title, Rating, 
CASE WHEN Rating >= 8 THEN 'Excellent' WHEN Rating >= 5 THEN 'Good' 
ELSE 'Average' END AS RatingCategory 
FROM Movies;
--Get the total number of bookings made by each user.	
SELECT u.UserID, u.Name, COUNT(b.BookingID) AS TotalBookings FROM Users u LEFT JOIN Bookings b ON u.UserID = b.UserID GROUP BY u.UserID, u.Name ORDER BY TotalBookings DESC;
--Find movies playing in at least two different cities.	
SELECT m.Title, COUNT(DISTINCT t.City) AS CityCount FROM Movies m JOIN Screens s ON m.MovieID = s.MovieID JOIN Theaters t ON s.TheaterID = t.TheaterID GROUP BY m.Title HAVING COUNT(DISTINCT t.City) > 1;
--Find the most frequently booked seats.	
SELECT SeatNumber, COUNT(*) AS BookingCount FROM Bookings GROUP BY SeatNumber ORDER BY BookingCount DESC;
--Identify users who have not made any bookings.	
SELECT u.UserID, u.Name FROM Users u LEFT JOIN Bookings b ON u.UserID = b.UserID WHERE b.BookingID IS NULL;
--Find the total earnings of each theater.	
SELECT t.Name, SUM(b.AmountPaid) AS TotalEarnings FROM Theaters t JOIN Screens s ON t.TheaterID = s.TheaterID JOIN Bookings b ON s.ScreenID = b.ScreenID GROUP BY t.Name;
--Retrieve the first and last booking date of each user.	
SELECT UserID, MIN(BookingDate) AS FirstBooking, MAX(BookingDate) AS LastBooking FROM Bookings GROUP BY UserID;
--Show the most popular movie genre based on bookings.	
SELECT m.Genre, COUNT(b.BookingID) AS TotalBookings FROM Movies m JOIN Bookings b ON m.MovieID = b.MovieID GROUP BY m.Genre ORDER BY TotalBookings DESC;
--Find users who booked movies rated above 8.	
SELECT DISTINCT u.Name, u.Email FROM Users u JOIN Bookings b ON u.UserID = b.UserID JOIN Movies m ON b.MovieID = m.MovieID WHERE m.Rating > 8;
--Retrieve the movies with the shortest and longest durations.	
SELECT Title, Duration FROM Movies WHERE Duration = (SELECT MAX(Duration) FROM Movies) OR Duration = (SELECT MIN(Duration) FROM Movies);
--List movies along with the number of bookings they received.	
SELECT m.Title, COUNT(b.BookingID) AS TotalBookings FROM Movies m LEFT JOIN Bookings b ON m.MovieID = b.MovieID GROUP BY m.Title ORDER BY TotalBookings DESC;
--Retrieve users and the total amount spent on bookings.	
SELECT u.Name, SUM(b.AmountPaid) AS TotalSpent FROM Users u JOIN Bookings b ON u.UserID = b.UserID GROUP BY u.Name ORDER BY TotalSpent DESC;
--Find the number of screens available in each theater.	
SELECT t.Name, COUNT(s.ScreenID) AS TotalScreens FROM Theaters t JOIN Screens s ON t.TheaterID = s.TheaterID GROUP BY t.Name;
--Identify the busiest booking day of the week.	
SELECT DATENAME(WEEKDAY, BookingDate) AS Weekday, COUNT(*) AS TotalBookings FROM Bookings GROUP BY DATENAME(WEEKDAY, BookingDate) ORDER BY TotalBookings DESC;
--List bookings made between two specific times of the day.	
SELECT * FROM Bookings WHERE CAST(BookingDate AS TIME) BETWEEN '10:00:00' AND '15:00:00';
--Get total seats booked per movie.	
SELECT m.Title, COUNT(b.SeatNumber) AS TotalSeatsBooked FROM Movies m JOIN Bookings b ON m.MovieID = b.MovieID GROUP BY m.Title;
--Find the city with the highest number of bookings.	
SELECT t.City, COUNT(b.BookingID) AS TotalBookings FROM Theaters t JOIN Screens s ON t.TheaterID = s.TheaterID JOIN Bookings b ON s.ScreenID = b.ScreenID GROUP BY t.City ORDER BY TotalBookings DESC;
--Retrieve movies where more than 80% of seats are booked.	
SELECT m.Title, COUNT(b.SeatNumber) * 100.0 / SUM(s.SeatingCapacity) AS BookingPercentage FROM Movies m JOIN Screens s ON m.MovieID = s.MovieID JOIN Bookings b ON s.ScreenID = b.ScreenID GROUP BY m.Title, s.SeatingCapacity HAVING COUNT(b.SeatNumber) * 100.0 / SUM(s.SeatingCapacity) > 80;
--List theaters and their total earnings exceeding $10,000.	
SELECT t.Name, SUM(b.AmountPaid) AS TotalEarnings FROM Theaters t JOIN Screens s ON t.TheaterID = s.TheaterID JOIN Bookings b ON s.ScreenID = b.ScreenID GROUP BY t.Name HAVING SUM(b.AmountPaid) > 10000;
--Find duplicate bookings for the same user and movie.	
SELECT UserID, MovieID, COUNT(*) AS DuplicateCount 
FROM Bookings 
GROUP BY UserID, MovieID HAVING COUNT(*) > 1;
--Retrieve users and their last booking date.	
SELECT UserID, MAX(BookingDate) AS LastBookingDate 
FROM Bookings GROUP BY UserID;
--Get the percentage of total bookings for each movie.	
SELECT m.Title, 
COUNT(b.BookingID) * 100.0 / (SELECT COUNT(*) FROM Bookings) AS BookingPercentage 
FROM Movies m LEFT JOIN Bookings b ON m.MovieID = b.MovieID GROUP BY m.Title;
