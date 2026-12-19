CREATE DATABASE MovieBookingDB;
USE MovieBookingDB;
CREATE TABLE Bookings (
    BookingID INT PRIMARY KEY,
    MovieName VARCHAR(50),
    Genre VARCHAR(30),
    Tickets INT,
    TicketPrice DECIMAL(10,2),
    PaymentMode VARCHAR(20),
    Status VARCHAR(20),
    Rating DECIMAL(2,1) NULL
);
INSERT INTO Bookings VALUES
(401, 'Leo', 'Action', 4, 250, 'UPI', 'Confirmed', 4.5),
(402, 'Jailer', 'Action', 2, 300, 'Card', 'Confirmed', 4.7),
(403, 'Good Night', 'Comedy', 3, 180, 'Cash', 'Cancelled', NULL),
(404, 'Vikram', 'Action', 5, 280, 'UPI', 'Confirmed', 4.9),
(405, 'Love Today', 'Romance', 2, 200, 'UPI', 'Pending', NULL),
(406, 'Doctor', 'Comedy', 6, 220, 'Card', 'Confirmed', 4.3),
(407, 'Master', 'Action', 1, 250, 'Cash', 'Confirmed', 4.1),
(408, 'Dada', 'Romance', 4, 190, 'Card', 'Pending', NULL),
(409, 'Don', 'Comedy', 3, 210, 'UPI', 'Confirmed', 4.2),
(410, 'Kaithi', 'Thriller', 5, 260, 'UPI', 'Confirmed', 4.8);

SELECT *
FROM Bookings
WHERE Status = 'Confirmed'
AND Genre IN ('Action', 'Thriller')
AND Tickets BETWEEN 2 AND 5
AND TicketPrice > 200
AND PaymentMode <> 'Cash';

SELECT
    MovieName,
    Tickets,
    TicketPrice,
    (Tickets * TicketPrice) AS Total_Amount
FROM Bookings
WHERE Status = 'Confirmed'
ORDER BY Total_Amount DESC
LIMIT 3;

SELECT
    SUM(Tickets) AS Total_Tickets_Sold,
    SUM(Tickets * TicketPrice) AS Total_Booking_Revenue,
    AVG(TicketPrice) AS Average_Ticket_Price,
    MIN(TicketPrice) AS Minimum_Ticket_Price,
    MAX(TicketPrice) AS Maximum_Ticket_Price
FROM Bookings
WHERE Status = 'Confirmed'
AND PaymentMode IN ('UPI', 'Card');

SELECT *
FROM Bookings
WHERE (MovieName LIKE '%a%' OR MovieName LIKE '___')
AND Rating IS NOT NULL
AND Genre <> 'Romance'
ORDER BY Rating DESC;

UPDATE Bookings
SET TicketPrice = TicketPrice - (TicketPrice * 20/100)
WHERE Status = 'Confirmed'
AND Tickets >= 4
AND PaymentMode = 'UPI'
AND Rating > 4.5;

INSERT INTO Bookings
VALUES (411, 'Amaran', 'Action', 3, 280, 'UPI', 'Pending', NULL);SELECT *,
       (Tickets * TicketPrice) AS Total_Amount
FROM Bookings
WHERE Status = 'Pending'
AND (Tickets * TicketPrice) > 500;