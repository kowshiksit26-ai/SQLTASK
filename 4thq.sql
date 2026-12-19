use task2;
CREATE TABLE MovieBookings (
    bookingID INT PRIMARY KEY,
    MovieName VARCHAR(50),
    genre VARCHAR(30),
    tickets INT,
    ticketPrice DECIMAL(10,2),
    PaymentMode VARCHAR(20),
    Status VARCHAR(20),
    rating DECIMAL(2,1)
);
INSERT INTO MovieBookings
(BookingID, MovieName, Genre, Tickets, TicketPrice, PaymentMode, Status, Rating)
VALUES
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
select *from moviebookings;

select * from moviebookings WHERE status="confirmed"
AND Genre IN("Action","Thriller")
AND Tickets BETWEEN 2 AND 5
AND Ticketprice > 200
AND paymentmode != "cash";

select moviename,tickets,ticketprice, (tickets*ticketprice)as Total_Amount from moviebookings
WHERE status="confirmed"
ORDER BY Total_Amount desc limit 3;

SELECT SUM(Tickets) AS Total_Tickets_Sold,
    SUM(Tickets * TicketPrice) AS Total_Booking_Revenue,
    AVG(TicketPrice) AS Average_Ticket_Price,
    MIN(TicketPrice) AS Minimum_Ticket_Price,
    MAX(TicketPrice) AS Maximum_Ticket_Price
    from moviebookings WHERE status="confirmed"
    AND paymentmode IN ("UPI","card");
    
    select * from moviebookings WHERE moviename like "%a%" OR LENGTH(moviename)=3
    AND rating IS NOT NULL
    AND genre != ("Romance")
    ORDER  BY rating desc;

SET sql_safe_updates=0;

 UPDATE moviebookings set ticketprice=ticketprice*0.80
 WHERE status="confirmed"
 AND tickets >=4
 AND paymentmode ="UPI"
 AND  rating>4.5;
 
 INSERT INTO moviebookings values(411,"Amaran","Action",3,280,"UPI","Pending",NULL);
 select * from moviebookings;
 SELECT bookingid,moviename, (tickets*ticketprice) as total_price FROM  moviebookings WHERE status="pending"
 AND (tickets*ticketprice) >500;
    