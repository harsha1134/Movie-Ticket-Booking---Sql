create database HAD


create table users(
		Userid			int					primary key,
		Name			varchar(30)			not null,
		Email			varchar(30)	unique	not null,
		Phone			varchar(30)			not null,
		User_Password	varchar(200)		not null,
);


create table Movies (
			Movie_ID		int			primary key,
			Title			varchar(30)	not null,			
			Genre			varchar(30)	not null, 
			Duration		int     	not null, 
			Language		varchar(30)	not null, 
			ReleaseDate		date		not null, 
			Rating			float check(rating between 1 and 10)		not null,
);


create table Theaters (
			Theater_ID			int					primary key, 
			T_Name				varchar(50)			not null,
			T_Location			varchar(150)			not null, 
			Contact				varchar(50)			not null,
);


create table Screens (
			ScreenID					int				primary key, 
			Theater_ID					int				not null, 
			ScreenNumber				varchar(15)		not null, 
			SeatingCapacity				int				not null,
			FOREIGN KEY (Theater_ID) REFERENCES Theaters(Theater_ID) ON DELETE CASCADE
);


----check
create table Seats (
			Seat_ID						int						primary key, 
			ScreenID					int						not null, 
			SeatNumber					varchar(15)				not null, 
			SeatType					varchar(15)				not null, 
			Price						float					not null,
			CONSTRAINT CHK_SeatTypes CHECK (SeatType IN ('Regular', 'Premium')),
			FOREIGN KEY (ScreenID) REFERENCES Screens(ScreenID) ON DELETE CASCADE
);
drop table Seats



create table Showtimes (
			Showtime_ID		int 		primary key,	
			Movie_ID			int			not null, 
			Theater_ID		int			not null, 
			ScreenID		int			not null, 
			ShowDate		date		not null, 
			ShowTime		time		not null,
			FOREIGN KEY (Movie_ID) REFERENCES Movies(Movie_ID) ,
			FOREIGN KEY (Theater_ID) REFERENCES Theaters(Theater_ID),
			FOREIGN KEY (ScreenID) REFERENCES Screens(ScreenID)
);

-----check
Create table Booking (
	Booking_Id		int				primary key,
	movie_id		int				not null,
	userid			int				not null, 
	Showtime_ID		int				not null, 
	BookingDate		date			not null, 
	TotalPrice		float			not null, 
	BookingStatus			varchar(30)		not null,
	CONSTRAINT CHK_BookingStatus CHECK (BookingStatus IN ('Confirmed', 'Pending', 'Cancelled'))
	FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
	FOREIGN KEY (Showtime_ID) REFERENCES Showtimes(showtime_ID),
	FOREIGN KEY (userid) REFERENCES users(userid)	
);
drop table booking
ALTER TABLE booking ADD SeatNumber int;



--BookedSeats table
Create table BookedSeats (
	BookedSeat_ID	int				primary key, 
	Booking_ID		int				not null, 
	Seat_ID			int				not null,
	FOREIGN KEY (Booking_ID) REFERENCES Booking(Booking_ID),
    FOREIGN KEY (Seat_ID) REFERENCES Seats(Seat_ID)
);
drop table bookedseats


-----check
--Payments table
Create table Payments (
	Payment_ID		int				primary key, 
	Booking_ID		int				not null, 
	Amount			float			not null, 
	PaymentMethod	varchar(30)		not null, 
	PaymentStatus	varchar(30)		not null, 
	TransactionDate	date			not null,
	CONSTRAINT paymentStatus CHECK (PaymentStatus IN ('Confirmed', 'Pending', 'Cancelled')),
	FOREIGN KEY (Booking_ID) REFERENCES Booking(Booking_ID),
);
drop table payments



--Discounts table
Create table Discounts (
	Discount_ID		int				primary key, 
	Code			varchar(30)		not null, 
	Discount_Percentage		float			not null, 
	ExpiryDate		date			not null,
);



--AppliedDiscounts table
Create table AppliedDiscounts (
	AppliedDiscount_ID	int			primary key, 
	Booking_ID			int			not null, 
	Discount_ID			int			not null,
	FOREIGN KEY (Booking_ID) REFERENCES Booking(Booking_ID),
    FOREIGN KEY (Discount_ID) REFERENCES Discounts(Discount_ID)
);
drop table AppliedDiscounts



-- Review Table
CREATE TABLE Review (
    Review_ID   INT PRIMARY KEY,
    UserID     INT NOT NULL,
    Movie_ID    INT NOT NULL,
    Rating      FLOAT NOT NULL,
    Comment     VARCHAR(255) NOT NULL,
    Review_Date DATE NOT NULL,
	FOREIGN KEY (userid) REFERENCES users(userid),
	FOREIGN KEY (Movie_ID) REFERENCES Movies(Movie_ID)
);



-- Favorites Table
CREATE TABLE Favorite (
    Favorite_ID INT PRIMARY KEY,
    UserID     INT NOT NULL,
    Movie_ID    INT NOT NULL,
	FOREIGN KEY	(userid) references users(userid),
	FOREIGN KEY	(movie_id) references movies(movie_id)
);



-- Admins Table
CREATE TABLE Admin (
    Admin_ID  INT PRIMARY KEY,
    Name      VARCHAR(50) NOT NULL,
    Email     VARCHAR(50) NOT NULL ,
    Phone     VARCHAR(15) NOT NULL,
    Password  VARCHAR(255) NOT NUll
);


-- Coupons Table
CREATE TABLE Coupons (
    Coupon_ID       INT PRIMARY KEY,
    Code            VARCHAR(20) NOT NULL UNIQUE,
    Discount_Amount INT NOT NULL,
    ExpiryDate      DATE NOT NULL
);




-- Notification Table
CREATE TABLE Notification (
    Notification_ID  INT PRIMARY KEY,
    UserID          INT NOT NULL,
    Message          VARCHAR(255) NOT NULL,
    Created_At       DATETIME NOT NULL,
    Status           VARCHAR(30) NOT NULL,
	FOREIGN KEY	(userid) references users(userid),
);




-- Refunds Table
CREATE TABLE Refund (
    Refund_ID       INT PRIMARY KEY,
    Payment_ID      INT NOT NULL,
    Amount          FLOAT NOT NULL,
    RefundStatus    VARCHAR(30) NOT NULL,
    Processed_Date  DATE NOT NULL,
	FOREIGN KEY	(Payment_ID) references Payments(Payment_ID),
);
drop table refund

INSERT INTO users VALUES
(1, 'Ravi Kumar', 'ravi.kumar@apmail.com', '9876543210', 'Ravi@123'),
(2, 'Suresh Reddy', 'suresh.reddy@apmail.com', '9876543211', 'Suresh@123'),
(3, 'Anusha Rao', 'anusha.rao@apmail.com', '9876543212', 'Anusha@123'),
(4, 'Madhavi Latha', 'madhavi.latha@apmail.com', '9876543213', 'Madhavi@123'),
(5, 'Venkatesh Babu', 'venkatesh.babu@apmail.com', '9876543214', 'Venkatesh@123'),
(6, 'Haritha Devi', 'haritha.devi@apmail.com', '9876543215', 'Haritha@123'),
(7, 'Naveen Kumar', 'naveen.kumar@apmail.com', '9876543216', 'Naveen@123'),
(8, 'Pavan Raju', 'pavan.raju@apmail.com', '9876543217', 'Pavan@123'),
(9, 'Sravan Kumar', 'sravan.kumar@apmail.com', '9876543218', 'Sravan@123'),
(10, 'Deepika Reddy', 'deepika.reddy@apmail.com', '9876543219', 'Deepika@123'),
(11, 'Prasad Goud', 'prasad.goud@apmail.com', '9876543220', 'Prasad@123'),
(12, 'Rajesh Yadav', 'rajesh.yadav@apmail.com', '9876543221', 'Rajesh@123'),
(13, 'Bhargavi Devi', 'bhargavi.devi@apmail.com', '9876543222', 'Bhargavi@123'),
(14, 'Ajay Varma', 'ajay.varma@apmail.com', '9876543223', 'Ajay@123'),
(15, 'Lakshmi Narayana', 'lakshmi.narayana@apmail.com', '9876543229', 'Lakshmi@123');
select * from users
delete from users

--Movies table values
INSERT INTO Movies VALUES  
(1, 'Game Changer', 'Action, Drama', 155, 'Telugu', '2025-01-10', 8.0),  
(2, 'Daaku Maharaaj', 'Action, Thriller', 145, 'Telugu', '2025-01-12', 7.5),  
(3, 'Sankranthiki Vasthunam', 'Family, Drama', 150, 'Telugu', '2025-01-14', 7.8),  
(4, 'Sivarapalli', 'Drama', 130, 'Telugu', '2025-01-24', 7.2),  
(5, 'Gandhi Tatha Chettu', 'Drama', 140, 'Telugu', '2025-01-24', 7.6),  
(6, 'Racharikam', 'Thriller', 135, 'Telugu', '2025-01-31', 7.4),  
(7, 'Veera Dheera Sooran: Part 2', 'Action, Adventure', 160, 'Telugu', '2025-03-27', 8.2),  
(8, 'Robinhood', 'Action, Thriller', 145, 'Telugu', '2025-03-28', 7.9),  
(9, 'Jack', 'Comedy, Drama', 125, 'Telugu', '2025-04-10', 7.1),  
(10, 'Ghaati', 'Thriller', 140, 'Telugu', '2025-04-18', 7.5),  
(11, 'Kannappa', 'Mythological', 150, 'Telugu', '2025-04-25', 7.8),  
(12, 'HIT: The Third Case', 'Crime, Thriller', 145, 'Telugu', '2025-05-01', 8.0),  
(13, 'Hari Hara Veera Mallu', 'Historical, Action', 155, 'Telugu', '2025-05-09', 8.3),  
(14, 'Kuberaa', 'Social Thriller', 150, 'Telugu', '2025-06-20', 8.1),   
(15, 'Raja Saab', 'Drama', 135, 'Telugu', '2025-07-10', 7.5); 
select * from Movies




--Theatre Table values
INSERT INTO Theaters VALUES
(1, 'PVR Cinemas', 'Vijayawada, Andhra Pradesh', '9865432101'),
(2, 'INOX Varun Beach', 'Visakhapatnam, Andhra Pradesh', '9865432102'),
(3, 'Cinepolis', 'Guntur, Andhra Pradesh', '9865432103'),
(4, 'Sangam Cinemas', 'Rajahmundry, Andhra Pradesh', '9865432104'),
(5, 'S2 Cinemas', 'Tirupati, Andhra Pradesh', '9865432105'),
(6, 'LEPL Icon Cinemas', 'Vijayawada, Andhra Pradesh', '9865432106'),
(7, 'V Max', 'Visakhapatnam, Andhra Pradesh', '9865432107'),
(8, 'Jagadamba Theatre', 'Visakhapatnam, Andhra Pradesh', '9865432108'),
(9, 'Swathi Cinemas', 'Kakinada, Andhra Pradesh', '9865432109'),
(10, 'Venkateswara Theatre', 'Nellore, Andhra Pradesh', '9865432110'),
(11, 'Srirama Theatre', 'Kadapa, Andhra Pradesh', '9865432111'),
(12, 'Ashoka 70mm', 'Ongole, Andhra Pradesh', '9865432112'),
(13, 'Venkatesa Theatre', 'Eluru, Andhra Pradesh', '9865432113'),
(14, 'Devi 70mm', 'Vizianagaram, Andhra Pradesh', '9865432114'),
(15, 'Balaji Theatre', 'Madanapalle, Andhra Pradesh', '9865432120');
select * from Theaters
delete from theaters



--Screens Table Values
INSERT INTO Screens VALUES
(1, 1, 'Screen 1', 250),
(2, 1, 'Screen 2', 200),
(3, 2, 'Screen 1', 180),
(4, 3, 'Screen 1', 220),
(5, 3, 'Screen 2', 250),
(6, 4, 'Screen 1', 300),
(7, 5, 'Screen 1', 150),
(8, 5, 'Screen 2', 180),
(9, 6, 'Screen 1', 230),
(10, 7, 'Screen 1', 190),
(11, 8, 'Screen 1', 240),
(12, 9, 'Screen 1', 260),
(13, 10, 'Screen 1', 170),
(14, 11, 'Screen 1', 210),
(15, 15, 'Screen 1', 250);
select * from Screens
delete from screens


--Seats table values
INSERT INTO Seats VALUES
(1, 1, 'A1', 'Regular', 150.00),
(2, 1, 'A2', 'Regular', 150.00),
(3, 1, 'B1', 'Premium', 250.00),
(4, 2, 'A1', 'Regular', 140.00),
(5, 2, 'A2', 'Regular', 140.00),
(6, 2, 'B1', 'Premium', 230.00),
(7, 3, 'A1', 'Regular', 160.00),
(8, 3, 'A2', 'Regular', 160.00),
(9, 3, 'B1', 'Premium', 260.00),
(10, 4, 'A1', 'Regular', 180.00),
(11, 4, 'A2', 'Regular', 180.00),
(12, 4, 'B1', 'Premium', 280.00),
(13, 5, 'A1', 'Regular', 200.00),
(14, 5, 'A2', 'Regular', 200.00),
(15, 5, 'B1', 'Premium', 300.00);
select * from Seats


--Showtimes Table Values
INSERT INTO Showtimes VALUES
(1, 1, 1, 1, '2025-01-10', '18:30:00'),
(2, 2, 2, 3, '2025-02-15', '20:00:00'),
(3, 3, 3, 5, '2025-03-20', '17:00:00'),
(4, 4, 4, 6, '2025-04-25', '19:00:00'),
(5, 5, 5, 7, '2025-05-30', '21:00:00'),
(6, 6, 6, 9, '2025-06-18', '16:00:00'),
(7, 7, 7, 10, '2025-07-05', '20:30:00'),
(8, 8, 8, 11, '2025-08-12', '18:00:00'),
(9, 9, 9, 12, '2025-09-20', '21:15:00'),
(10, 10, 10, 13, '2025-10-28', '19:30:00'),
(11, 11, 11, 14, '2025-11-14', '20:00:00'),
(12, 12, 12, 15, '2025-12-01', '18:45:00'),
(13, 13, 1, 2, '2026-01-10', '17:30:00'),
(14, 14, 2, 4, '2026-02-20', '19:00:00'),
(15, 15, 3, 5, '2026-03-05', '20:15:00');
select * from Showtimes


-- Insert into Booking
INSERT INTO Booking VALUES
(1, 1, 1, 1, '2025-01-10', 300.00, 'Confirmed'),
(2, 2, 2, 2, '2025-02-15', 420.00, 'Confirmed'),
(3, 3, 3, 3, '2025-03-20', 480.00, 'Confirmed'),
(4, 4, 4, 4, '2025-04-25', 540.00, 'Pending'),
(5, 5, 5, 5, '2025-05-30', 600.00, 'Confirmed'),
(6, 6, 6, 6, '2025-06-18', 450.00, 'Cancelled'),
(7, 7, 7, 7, '2025-07-05', 320.00, 'Confirmed'),
(8, 8, 8, 8, '2025-08-12', 280.00, 'Confirmed'),
(9, 9, 9, 9, '2025-09-20', 400.00, 'Pending'),
(10, 10, 10, 10, '2025-10-28', 350.00, 'Confirmed'),
(11, 11, 11, 11, '2025-11-14', 430.00, 'Confirmed'),
(12, 12, 12, 12, '2025-12-01', 250.00, 'Cancelled'),
(13, 13, 13, 13, '2026-01-10', 290.00, 'Confirmed'),
(14, 14, 14, 14, '2026-02-20', 310.00, 'Confirmed'),
(15, 15, 15, 15, '2026-03-05', 375.00, 'Pending');
select * from Booking
delete from booking


-- Insert into BookedSeats
INSERT INTO BookedSeats VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 5, 5),
(6, 6, 6),
(7, 7, 7),
(8, 8, 8),
(9, 9, 9),
(10, 10, 10),
(11, 11, 11),
(12, 12, 12),
(13, 13, 13),
(14, 14, 14),
(15, 15, 15);
select * from Bookedseats


-- Insert into Payments
INSERT INTO Payments VALUES
(1, 1, 300.00, 'Credit Card', 'Completed', '2025-01-10'),
(2, 2, 420.00, 'Debit Card', 'Completed', '2025-02-15'),
(3, 3, 480.00, 'UPI', 'Completed', '2025-03-20'),
(4, 4, 540.00, 'Net Banking', 'Pending', '2025-04-25'),
(5, 5, 600.00, 'Credit Card', 'Completed', '2025-05-30'),
(6, 6, 450.00, 'UPI', 'Cancelled', '2025-06-18'),
(7, 7, 320.00, 'Credit Card', 'Completed', '2025-07-05'),
(8, 8, 280.00, 'Debit Card', 'Completed', '2025-08-12'),
(9, 9, 400.00, 'UPI', 'Pending', '2025-09-20'),
(10, 10, 350.00, 'Net Banking', 'Completed', '2025-10-28'),
(11, 11, 430.00, 'Credit Card', 'Completed', '2025-11-14'),
(12, 12, 250.00, 'UPI', 'Cancelled', '2025-12-01'),
(13, 13, 290.00, 'Debit Card', 'Completed', '2026-01-10'),
(14, 14, 310.00, 'Credit Card', 'Completed', '2026-02-20'),
(15, 15, 375.00, 'UPI', 'Pending', '2026-03-05');
select * from payments



-- Insert into Discounts
INSERT INTO Discounts VALUES
(1, 'WELCOME10', 10, '2025-12-31'),
(2, 'SUMMER15', 15, '2025-06-30'),
(3, 'WINTER20', 20, '2025-02-28'),
(4, 'FESTIVE25', 25, '2025-10-15'),
(5, 'HOLIDAY30', 30, '2025-04-01'),
(6, 'NEWYEAR35', 35, '2026-01-01'),
(7, 'SPRING10', 10, '2025-03-20'),
(8, 'RAINY15', 15, '2025-07-15'),
(9, 'DIWALI25', 25, '2025-11-05'),
(10, 'XMAS20', 20, '2025-12-25'),
(11, 'FREEDOM50', 50, '2025-08-15'),
(12, 'BONUS5', 5, '2025-09-01'),
(13, 'MONSOON40', 40, '2025-07-30'),
(14, 'CYBERMON10', 10, '2025-11-29'),
(15, 'REPUBLIC20', 20, '2026-01-26');
select * from Discounts


-- Insert into AppliedDiscounts
INSERT INTO AppliedDiscounts VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 5, 5),
(6, 6, 6),
(7, 7, 7),
(8, 8, 8),
(9, 9, 9),
(10, 10, 10),
(11, 11, 11),
(12, 12, 12),
(13, 13, 13),
(14, 14, 14),
(15, 15, 15);
select * from AppliedDiscounts



-- Insert into Review
INSERT INTO Review VALUES
(1, 1, 1, 4.5, 'Great movie!', '2025-01-11'),
(2, 2, 2, 3.0, 'It was okay.', '2025-02-16'),
(3, 3, 3, 5.0, 'Amazing experience!', '2025-03-21'),
(4, 4, 4, 4.0, 'Worth watching.', '2025-04-26'),
(5, 5, 5, 2.5, 'Not up to the mark.', '2025-05-31'),
(6, 6, 6, 4.2, 'Enjoyable!', '2025-06-05'),
(7, 7, 7, 3.8, 'Good storyline.', '2025-07-12'),
(8, 8, 8, 4.7, 'Highly recommended.', '2025-08-20'),
(9, 9, 9, 2.0, 'Disappointing.', '2025-09-25'),
(10, 10, 10, 5.0, 'Masterpiece!', '2025-10-30'),
(11, 11, 11, 3.5, 'Average watch.', '2025-11-10'),
(12, 12, 12, 4.8, 'Loved it.', '2025-12-05'),
(13, 13, 13, 3.9, 'Interesting concept.', '2026-01-15'),
(14, 14, 14, 4.6, 'Good performances.', '2026-02-20'),
(15, 15, 15, 2.8, 'Could be better.', '2026-03-05');
select * from Review



-- Insert into Favorite
INSERT INTO Favorite VALUES
(1, 1, 1),
(2, 2, 3),
(3, 3, 5),
(4, 4, 2),
(5, 5, 4),
(6, 6, 6),
(7, 7, 7),
(8, 8, 8),
(9, 9, 9),
(10, 10, 10),
(11, 11, 11),
(12, 12, 12),
(13, 13, 13),
(14, 14, 14),
(15, 15, 15);
select * from Favorite




-- Insert into Admin
INSERT INTO Admin VALUES
(1, 'Ravi Kumar', 'ravi.kumar@apmovies.com', '9000000001', 'Admin@123'),
(2, 'Priya Sharma', 'priya.sharma@apmovies.com', '9000000002', 'Admin@456'),
(3, 'Ajay Reddy', 'ajay.reddy@apmovies.com', '9000000003', 'Admin@789'),
(4, 'Sneha Verma', 'sneha.verma@apmovies.com', '9000000004', 'Admin@101'),
(5, 'Rahul Singh', 'rahul.singh@apmovies.com', '9000000005', 'Admin@202'),
(6, 'Meena Joshi', 'meena.joshi@apmovies.com', '9000000006', 'Admin@303'),
(7, 'Vikram Rao', 'vikram.rao@apmovies.com', '9000000007', 'Admin@404'),
(8, 'Anjali Patel', 'anjali.patel@apmovies.com', '9000000008', 'Admin@505'),
(9, 'Deepak Choudhury', 'deepak.choudhury@apmovies.com', '9000000009', 'Admin@606'),
(10, 'Lakshmi Narayan', 'lakshmi.narayan@apmovies.com', '9000000010', 'Admin@707'),
(11, 'Kiran Kumar', 'kiran.kumar@apmovies.com', '9000000011', 'Admin@808'),
(12, 'Pooja Jain', 'pooja.jain@apmovies.com', '9000000012', 'Admin@909'),
(13, 'Arjun Das', 'arjun.das@apmovies.com', '9000000013', 'Admin@010'),
(14, 'Sanjana Iyer', 'sanjana.iyer@apmovies.com', '9000000014', 'Admin@111'),
(15, 'Rajesh Pillai', 'rajesh.pillai@apmovies.com', '9000000015', 'Admin@212');
select * from Admin




-- Insert into Coupons
INSERT INTO Coupons VALUES
(1, 'COUPON50', 50, '2025-12-31'),
(2, 'SUMMER30', 30, '2025-06-30'),
(3, 'WINTER20', 20, '2025-02-28'),
(4, 'FESTIVE40', 40, '2025-10-15'),
(5, 'HOLIDAY10', 10, '2025-04-01'),
(6, 'SPRING15', 15, '2025-03-20'),
(7, 'MONSOON25', 25, '2025-07-25'),
(8, 'YEAR-END35', 35, '2025-12-20'),
(9, 'NEWYEAR22', 22, '2025-01-05'),
(10, 'AUTUMN18', 18, '2025-09-10'),
(11, 'WINDSALE12', 12, '2025-08-15'),
(12, 'BIGDEAL28', 28, '2025-11-11'),
(13, 'FAMILY50', 50, '2025-06-01'),
(14, 'WEEKEND20', 20, '2025-05-12'),
(15, 'FLASHSALE5', 5, '2025-04-30');
select * from Coupons



-- Insert into Notification
INSERT INTO Notification VALUES
(1, 1, 'Booking Confirmed', '2025-01-10 18:30:00', 'Sent'),
(2, 2, 'Payment Successful', '2025-02-15 20:00:00', 'Sent'),
(3, 3, 'Showtime Reminder', '2025-03-20 16:00:00', 'Sent'),
(4, 4, 'Booking Cancelled', '2025-04-25 19:00:00', 'Sent'),
(5, 5, 'Refund Processed', '2025-05-30 21:00:00', 'Sent'),
(6, 6, 'Booking Confirmed', '2025-06-05 17:15:00', 'Sent'),
(7, 7, 'Payment Pending', '2025-07-12 20:45:00', 'Pending'),
(8, 8, 'Showtime Reminder', '2025-08-20 14:30:00', 'Sent'),
(9, 9, 'Booking Failed', '2025-09-25 22:00:00', 'Failed'),
(10, 10, 'Payment Successful', '2025-10-30 11:00:00', 'Sent'),
(11, 11, 'Refund Pending', '2025-11-14 15:45:00', 'Pending'),
(12, 12, 'Showtime Reminder', '2025-12-05 12:00:00', 'Sent'),
(13, 13, 'Booking Confirmed', '2026-01-15 10:30:00', 'Sent'),
(14, 14, 'Payment Failed', '2026-02-20 16:00:00', 'Failed'),
(15, 15, 'Booking Cancelled', '2026-03-05 14:45:00', 'Sent');
select * from Notification



-- Insert into Refund
INSERT INTO Refund VALUES
(1, 1, 120.00, 'Processed', '2025-01-15'),
(2, 2, 145.00, 'Pending', '2025-02-16'),
(3, 3, 125.00, 'Rejected', '2025-02-18'),
(4, 4, 150.00, 'Processed', '2025-03-01'),
(5, 5, 170.00, 'Processed', '2025-03-10'),
(6, 6, 140.00, 'Pending', '2025-04-05'),
(7, 7, 155.00, 'Rejected', '2025-04-12'),
(8, 8, 165.00, 'Processed', '2025-05-20'),
(9, 9, 110.00, 'Pending', '2025-05-25'),
(10, 10, 180.00, 'Processed', '2025-06-15'),
(11, 11, 195.00, 'Rejected', '2025-06-22'),
(12, 12, 200.00, 'Pending', '2025-07-10'),
(13, 13, 210.00, 'Processed', '2025-07-18'),
(14, 14, 130.00, 'Pending', '2025-08-05'),
(15, 15, 175.00, 'Rejected', '2025-08-15');
select * from refund




--Queries


--Retrive all the users
select * from users

--Retrive all the movies
select * from Movies

--Retrive all the Theaters
select * from Theaters

--Retrive all the Screens
select * from Screens

--Retrive all the seats
select * from Seats

--Retrive all the showtimes
select * from Showtimes

-- Get all users who have not booked any tickets.
SELECT * FROM users
WHERE Userid NOT IN (
    SELECT DISTINCT Userid FROM Booking
);

--Find movies with a rating above the average rating.
SELECT * FROM Movies
WHERE Rating > (
    SELECT AVG(Rating) FROM Movies
);

--Get theaters that have more than 3 screens.
SELECT * FROM Theaters
WHERE Theater_ID IN (
    SELECT Theater_ID FROM Screens
    GROUP BY Theater_ID
    HAVING COUNT(*) > 0
);

--Find the cheapest seat available for each screen.
SELECT * FROM Seats S
WHERE Price = (
    SELECT MIN(Price) FROM Seats
    WHERE ScreenID = S.ScreenID
);

--List all showtimes for movies longer than 150 minutes.
SELECT * FROM Showtimes
WHERE Movie_ID IN (
    SELECT Movie_ID FROM Movies
    WHERE Duration > 150
);

--Get the names of users who booked seats of type 'Premium'.
SELECT Name, Userid FROM users
WHERE Userid IN (
    SELECT DISTINCT B.Userid FROM Booking B
    JOIN BookedSeats BS ON B.Booking_ID = BS.Booking_ID
    JOIN Seats S ON BS.Seat_ID = S.Seat_ID
    WHERE S.SeatType = 'regular'
);

--Find theaters that have hosted at least one movie rated above 8.
SELECT DISTINCT T.* FROM Theaters T
WHERE EXISTS (
    SELECT 1 FROM Showtimes S
    JOIN Movies M ON S.Movie_ID = M.Movie_ID
    WHERE M.Rating > 8 AND S.Theater_ID = T.Theater_ID
);

--Retrieve all movies available in a specific language (e.g., 'English').
SELECT * FROM Movies
WHERE Language = 'telugu';

--Find the total number of seats available in each theater.
SELECT T.Theater_ID, T.T_Name, SUM(S.SeatingCapacity) AS TotalSeats
FROM Theaters T
JOIN Screens S ON T.Theater_ID = S.Theater_ID
GROUP BY T.Theater_ID, T.T_Name;

--Get the most expensive seat for each screen.
SELECT ScreenID, SeatNumber, SeatType, Price
FROM Seats S1
WHERE Price = (
    SELECT MAX(Price) FROM Seats S2
    WHERE S1.ScreenID = S2.ScreenID
);

---------------------------------------------------------------------------


--Find Users Who Have Booked a Movie 
	SELECT Name, Email 
	FROM Users
	WHERE UserID IN (
		SELECT UserID 
		FROM Booking 
		WHERE BookingStatus = 'Confirmed'
	);


--Find Movies Not Booked by Any User
SELECT Title 
FROM Movies 
WHERE Movie_ID NOT IN (
    SELECT Movie_ID 
    FROM Booking
);


--Get Theaters With No Screens 
SELECT T_Name, T_Location 
FROM Theaters t
WHERE NOT EXISTS (
    SELECT 1 
    FROM Screens s 
    WHERE s.Theater_ID = t.Theater_ID
);



--Find Users Who Have Applied a Discount 
SELECT Name 
FROM Users
WHERE UserID IN (
    SELECT Booking.UserID
    FROM AppliedDiscounts
    JOIN Booking ON AppliedDiscounts.Booking_ID = Booking.Booking_ID
);


--Retrieve all bookings made in the last 7 days.	
SELECT * FROM Booking
WHERE BookingDate >= DATEADD(DAY, -7, GETDATE());


--Find Screens With Less Than Average Seating Capacity 
SELECT ScreenNumber, SeatingCapacity
FROM Screens
WHERE SeatingCapacity < (
    SELECT AVG(SeatingCapacity)
    FROM Screens
);



--Retrieve Bookings With Payment Status 
SELECT Booking_ID, TotalPrice, BookingStatus 
FROM Booking
WHERE Booking_ID IN (
    SELECT Booking_ID 
    FROM Payments 
    WHERE PaymentStatus = 'CONFIRMED'
);



--Get Movies With No Successful Payments 
SELECT Title
FROM Movies
WHERE Movie_ID NOT IN (
    SELECT DISTINCT Movie_ID
    FROM Booking
    WHERE Booking_ID IN (
        SELECT Booking_ID 
        FROM Payments 
        WHERE PaymentStatus = 'Success'
    )
);


--Find Theaters That Have Screened a Specific Movie 
SELECT T_Name 
FROM Theaters
WHERE Theater_ID IN (
    SELECT Theater_ID 
    FROM Showtimes
    WHERE Movie_ID = (
        SELECT Movie_ID 
        FROM Movies
        WHERE Title = 'Game Changer'
    )
);


--List Movies with High Ratings
SELECT M.Title, M.Rating
FROM Movies M
WHERE M.Rating > (
  SELECT AVG(Rating) 
  FROM Movies
  WHERE Genre = M.Genre
);



-----------------------------------------------------------------------
--Find Users with Bookings
SELECT U.Name
FROM Users U
WHERE EXISTS (
  SELECT 1 
  FROM Booking B 
  WHERE B.UserID = U.UserID
);


--Find all movies booked by a specific user (replace UserID with actual ID).	
SELECT m.Title, b.BookingDate 
FROM Movies m JOIN Booking b ON m.Movie_ID = b.Movie_ID 
WHERE b.UserID = 1;


--Count the number of bookings per day for the last month.	
SELECT CAST(BookingDate AS DATE) AS BookingDay, 
COUNT(*) AS TotalBookings FROM Booking 
WHERE BookingDate >= DATEADD(MONTH, -1, GETDATE()) 
GROUP BY CAST(BookingDate AS DATE) ORDER BY BookingDay DESC;


--Find movies that have never been booked.	
SELECT m.Title FROM Movies m LEFT JOIN Booking b ON m.Movie_ID = b.Movie_ID 
WHERE b.Booking_ID IS NULL;


--List users who have booked tickets for a specific movie (replace MovieID).	
SELECT u.Name, u.Email, b.BookingDate 
FROM Users u JOIN Booking b ON u.UserID = b.UserID 
WHERE b.Movie_ID = 2;


--Find theaters with the highest average seating capacity.	
SELECT t.T_Name, AVG(s.SeatingCapacity) AS AvgCapacity 
FROM Theaters t JOIN Screens s ON t.Theater_ID = s.Theater_ID 
GROUP BY t.T_Name ORDER BY AvgCapacity DESC;


--List all movies and categorize them based on ratings.	
SELECT Title, Rating, 
CASE WHEN Rating >= 8 THEN 'Excellent' WHEN Rating >= 5 THEN 'Good' 
ELSE 'Average' END AS RatingCategory 
FROM Movies;


--Get the total number of bookings made by each user.	
SELECT u.UserID, u.Name, COUNT(b.Booking_ID) AS TotalBookings 
FROM Users u LEFT JOIN Booking b ON u.UserID = b.UserID 
GROUP BY u.UserID, u.Name ORDER BY TotalBookings DESC;



--Identify users who have not made any bookings.	
SELECT u.UserID, u.Name 
FROM Users u LEFT JOIN Booking b ON u.UserID = b.UserID 
WHERE b.Booking_ID IS NULL;



--Retrieve the first and last booking date of each user.	
SELECT UserID, MIN(BookingDate) AS FirstBooking, 
MAX(BookingDate) AS LastBooking 
FROM Booking GROUP BY UserID;



--Show the most popular movie genre based on bookings.	
SELECT m.Genre, COUNT(b.Booking_ID) AS TotalBookings 
FROM Movies m JOIN Booking b ON m.Movie_ID = b.Movie_ID 
GROUP BY m.Genre ORDER BY TotalBookings DESC;


--Find users who booked movies rated above 8.	
SELECT DISTINCT u.Name, u.Email 
FROM Users u JOIN Booking b ON u.UserID = b.UserID JOIN Movies m ON b.Movie_ID = m.Movie_ID 
WHERE m.Rating > 8;


--Retrieve the movies with the shortest and longest durations.	
SELECT Title, Duration FROM Movies 
WHERE Duration = (SELECT MAX(Duration) FROM Movies) OR Duration = (SELECT MIN(Duration) FROM Movies);


--List movies along with the number of bookings they received.	
SELECT m.Title, COUNT(b.Booking_ID) AS TotalBookings 
FROM Movies m LEFT JOIN Booking b ON m.Movie_ID = b.Movie_ID 
GROUP BY m.Title ORDER BY TotalBookings DESC;



--Find the number of screens available in each theater.	
SELECT t.T_Name, COUNT(s.ScreenID) AS TotalScreens 
FROM Theaters t JOIN Screens s ON t.Theater_ID = s.Theater_ID GROUP BY t.T_Name;


--Identify the busiest booking day of the week.	
SELECT DATENAME(WEEKDAY, BookingDate) AS Weekday, 
COUNT(*) AS TotalBookings FROM Booking
GROUP BY DATENAME(WEEKDAY, BookingDate) 
ORDER BY TotalBookings DESC;



--Find duplicate bookings for the same user and movie.	
SELECT UserID, Movie_ID, COUNT(*) AS DuplicateCount 
FROM Booking
GROUP BY UserID, Movie_ID HAVING COUNT(*) > 1;


--Retrieve users and their last booking date.	
SELECT UserID, MAX(BookingDate) AS LastBookingDate 
FROM Booking GROUP BY UserID;


--Get the percentage of total bookings for each movie.	
SELECT m.Title, 
COUNT(b.Booking_ID) * 100.0 / (SELECT COUNT(*) FROM Booking) AS BookingPercentage 
FROM Movies m LEFT JOIN Booking b ON m.Movie_ID = b.Movie_ID GROUP BY m.Title;


--Retrieve all bookings made on '2025-03-15'.
SELECT * FROM Booking
WHERE BookingDate = '2025-03-15'

--Count the number of confirmed bookings.
SELECT COUNT(*) as confirmed_bookings 
FROM Booking
WHERE BookingStatus = 'Confirmed';

--List all payments made via Credit Card.
SELECT * FROM Payments 
WHERE PaymentMethod = 'Credit Card';

--Retrieve bookings with a discount of more than 15%.
SELECT B.*
FROM Booking B
JOIN AppliedDiscounts AD ON B.Booking_ID = AD.Booking_ID
JOIN Discounts D ON AD.Discount_ID = D.Discount_ID
WHERE D.Discount_Percentage > 15;

--Find the total revenue generated from confirmed bookings.
SELECT SUM(TotalPrice) as total_Amount FROM Booking 
WHERE BookingStatus = 'Confirmed';

--List all users who have booked seats but their payments are pending.
SELECT B.*
FROM Booking B
JOIN Payments P ON B.Booking_ID = P.Booking_ID
WHERE P.PaymentStatus = 'Pending';

--Retrieve the most popular seat that has been booked the most times. 
SELECT TOP 1 Seat_ID, COUNT(*) AS BookingCount
FROM BookedSeats
GROUP BY Seat_ID
ORDER BY BookingCount DESC;

--List all bookings with no applied discounts.
SELECT B.*
FROM Booking B
LEFT JOIN AppliedDiscounts AD ON B.Booking_ID = AD.Booking_ID
WHERE AD.Booking_ID IS NULL;

--Retrieve all transactions that occurred after '2025-03-20'.
SELECT * FROM Payments 
WHERE TransactionDate > '2025-03-20';

--Find the average discount applied on bookings.
SELECT AVG(D.Discount_Percentage) As avg_dis
FROM AppliedDiscounts AD
JOIN Discounts D ON AD.Discount_ID = D.Discount_ID;

--Count the number of cancelled bookings.
SELECT COUNT(*) as show_cancelled FROM Booking
WHERE BookingStatus = 'Cancelled';


--Retrieve the highest payment made.
SELECT MAX(Amount) as Max_cost 
FROM Payments;


--Retrieve the payment details for booking ID 10.
SELECT * FROM Payments 
WHERE Booking_ID = 10;

--List all discounts expiring on '2025-03-20'.
SELECT * FROM Discounts 
WHERE ExpiryDate = '2025-03-20';

--Find the total revenue from each payment method.
SELECT PaymentMethod, SUM(Amount) AS TotalRevenue
FROM Payments
GROUP BY PaymentMethod;

--Retrieve the details of all bookings with applied discounts.
SELECT B.*, D.Code, D.Discount_Percentage
FROM Booking B
JOIN AppliedDiscounts AD ON B.Booking_ID = AD.Booking_ID
JOIN Discounts D ON AD.Discount_ID = D.Discount_ID;

--List all users who have not made any booking.
SELECT U.*
FROM Users U
LEFT JOIN Booking B ON U.UserID = B.UserID
WHERE B.Booking_ID IS NULL;

--Count the number of bookings for each day.
SELECT BookingDate, COUNT(*) AS BookingCount
FROM Booking
GROUP BY BookingDate;

--Retrieve all bookings with payments greater than 150.
SELECT B.*
FROM Booking B
JOIN Payments P ON B.Booking_ID = P.Booking_ID
WHERE P.Amount > 150;

--Retrieve all users who have applied a discount code.
SELECT DISTINCT B.UserID
FROM Booking B
JOIN AppliedDiscounts AD ON B.Booking_ID = AD.Booking_ID;

--Find the booking with the highest discount applied. 
SELECT TOP 1 B.*, D.Discount_Percentage
FROM Booking B
JOIN AppliedDiscounts AD ON B.Booking_ID = AD.Booking_ID
JOIN Discounts D ON AD.Discount_ID = D.Discount_ID
ORDER BY D.Discount_Percentage DESC;


--List the total number of seats booked for each booking.
SELECT B.Booking_ID, COUNT(BS.Seat_ID) AS TotalSeats
FROM Booking B
JOIN BookedSeats BS ON B.Booking_ID = BS.Booking_ID
GROUP BY B.Booking_ID;

--Retrieve the payment status for each booking.
SELECT B.Booking_ID, P.PaymentStatus
FROM Booking B
LEFT JOIN Payments P ON B.Booking_ID = P.Booking_ID;

-- List all expired discounts
SELECT * 
FROM Discounts  
WHERE ExpiryDate < GETDATE();


--Find the average payment amount.
SELECT AVG(Amount) as Avg_payment 
FROM Payments;

--Retrieve all bookings with more than two seats.
SELECT B.Booking_ID, COUNT(BS.Seat_ID) AS SeatCount
FROM BookedSeats BS
JOIN Booking B ON BS.Booking_ID = B.Booking_ID
GROUP BY B.Booking_ID
HAVING COUNT(BS.Seat_ID) > 0;

--Retrieve all failed payments.
SELECT * FROM Payments 
WHERE PaymentStatus = 'Cancelled';

--Count total users who made bookings.
SELECT COUNT(DISTINCT UserID) As Userids 
FROM Booking;

--List all bookings with the highest discount applied.
SELECT B.*, D.Discount_Percentage
FROM Booking B
JOIN AppliedDiscounts AD ON B.Booking_ID = AD.Booking_ID
JOIN Discounts D ON AD.Discount_ID = D.Discount_ID
WHERE D.Discount_Percentage = (SELECT MAX(Discount_Percentage) FROM Discounts);

--Retrieve all bookings with payment status 'Success'.
SELECT B.*
FROM Booking B
JOIN Payments P ON B.Booking_ID = P.Booking_ID
WHERE P.PaymentStatus = 'completed';

--Find the total number of discounts applied.
SELECT COUNT(*) as Discounts_applied
FROM AppliedDiscounts;

--Retrieve the booking with the earliest date.
SELECT TOP 1 * FROM Booking 
ORDER BY BookingDate 
ASC ;

--Find the total revenue for each user.
SELECT UserID, SUM(TotalPrice) AS TotalRevenue
FROM Booking
GROUP BY UserID;

--Retrieve the last payment made.
SELECT TOP 1 * FROM Payments 
ORDER BY TransactionDate DESC;

--Find all bookings made in the last 7 days.------------------------
SELECT * 
FROM Booking 
WHERE BookingDate >= DATEADD(DAY, -7, GETDATE());


--Count the number of successful payments.
SELECT COUNT(*) As No_of_Confirmed_payments
FROM Payments 
WHERE PaymentStatus = 'completed';

--List all unique discount codes applied.
SELECT DISTINCT D.Code
FROM Discounts D
JOIN AppliedDiscounts AD ON D.Discount_ID = AD.Discount_ID;

--Find the user who spent the most money. 
SELECT TOP 1 UserID, SUM(TotalPrice) AS TotalSpent
FROM Booking
GROUP BY UserID
ORDER BY TotalSpent DESC;

--Retrieve the earliest applied discount.
SELECT TOP 1 * FROM AppliedDiscounts 
ORDER BY AppliedDiscount_ID 
ASC ;

--Count the number of payments made for each booking.
SELECT Booking_ID, COUNT(*) AS PaymentCount
FROM Payments
GROUP BY Booking_ID;

--Find all bookings that have not been paid for.
SELECT B.*
FROM Booking B
LEFT JOIN Payments P ON B.Booking_ID = P.Booking_ID
WHERE P.Payment_ID IS NULL;

--List all bookings made by user ID 5.
SELECT * FROM Booking 
WHERE UserID = 5;

--Retrieve the payment method used most frequently.
SELECT TOP 1 PaymentMethod, COUNT(*) AS MethodCount
FROM Payments
GROUP BY PaymentMethod
ORDER BY MethodCount DESC

--Find the latest applied discount.
SELECT TOP 1 * FROM AppliedDiscounts 
ORDER BY AppliedDiscount_ID DESC ;

--Count the number of distinct users who made successful payments.
SELECT COUNT(DISTINCT B.UserID) As Payments_completed
FROM Booking B
JOIN Payments P ON B.Booking_ID = P.Booking_ID
WHERE P.PaymentStatus = 'completed';

--List all bookings that have no seats booked.
SELECT B.*
FROM Booking B
LEFT JOIN BookedSeats BS ON B.Booking_ID = BS.Booking_ID
WHERE BS.BookedSeat_ID IS NULL;

--Find the maximum number of seats booked in a single booking.
SELECT TOP 1 Booking_ID, COUNT(Seat_ID) AS SeatCount
FROM BookedSeats
GROUP BY Booking_ID
ORDER BY SeatCount DESC

--Retrieve the total revenue from successful payments.
SELECT SUM(Amount) as total_sum 
FROM Payments 
WHERE PaymentStatus = 'completed';

--List all bookings with payment method 'UPI'.
SELECT B.*
FROM Booking B
JOIN Payments P ON B.Booking_ID = P.Booking_ID
WHERE P.PaymentMethod = 'UPI';



--Retrieve all reviews.
  SELECT * FROM Review;

--Get all favorite movies of user 101.
  SELECT * FROM Favorite 
  WHERE UserID = 1

--Fetch all admin details
  SELECT * FROM Admin

--List all available coupons
  SELECT * FROM Coupons

--Retrieve all notifications sent to user 102.
  SELECT * FROM Notification 
  WHERE UserID = 10

--Get all refund requests that are still pending
  SELECT * FROM Refund 
  WHERE RefundStatus = 'Pending'

--Get all reviews with a rating above 4.0.
  SELECT * FROM Review
  WHERE Rating > 4.0

--List all expired coupons.
  SELECT * FROM Coupons 
  WHERE ExpiryDate < GETDATE()

--Retrieve all successful refund transactions
  SELECT * FROM Refund 
  WHERE RefundStatus = 'Processed'

--Sort reviews in descending order by rating.
   SELECT * FROM Review 
   ORDER BY Rating DESC

--Get the latest notifications (sorted by date).
   SELECT * FROM Notification 
   ORDER BY Created_At DESC

--Sort admin list alphabetically.
   SELECT * FROM Admin 
   ORDER BY Name ASC

--Count total number of reviews.
   SELECT COUNT(*) AS TotalReviews 
   FROM Review

--Find the average rating for movie 501.
   SELECT AVG(Rating) AS AvgRating 
   FROM Review 
   WHERE Movie_ID = 15

--Get the number of users who marked movie 505 as favorite.
   SELECT COUNT(*) AS TotalFavorites 
   FROM Favorite 
   WHERE Movie_ID = 5

--Find the highest discount offered in coupons.
   SELECT MAX(Discount_Amount) AS MaxDiscount 
   FROM Coupons

--Find the lowest refund amount
   SELECT MIN(Amount) AS MinRefund 
   FROM Refund;

--Retrieve reviews along with user and movie IDs
   SELECT R.Review_ID, R.UserID, R.Movie_ID, R.Rating, R.Comment, R.Review_Date 
   FROM Review R
   INNER JOIN Favorite F ON R.Movie_ID = F.Movie_ID

--Fetch notifications along with corresponding user IDs.
   SELECT N.Notification_ID, N.UserID, N.Message, N.Created_At, N.Status 
   FROM Notification N
   INNER JOIN Favorite F ON N.UserID = F.UserID

--List all refunds and their corresponding payment IDs*
   SELECT R.Refund_ID, R.Payment_ID, R.Amount, R.RefundStatus, R.Processed_Date 
   FROM Refund R
   INNER JOIN Coupons C ON R.Amount = C.Discount_Amount

--Find users who have reviewed movies that are also their favorites.
   SELECT DISTINCT R.UserID, R.Movie_ID, R.Rating 
   FROM Review R
   INNER JOIN Favorite F ON R.UserID = F.UserID AND R.Movie_ID = F.Movie_ID

--Retrieve admins who have processed refunds
   SELECT A.Admin_ID, A.Name, R.Refund_ID, R.Amount, R.RefundStatus 
   FROM Admin A
   INNER JOIN Refund R ON A.Admin_ID = R.Refund_ID

--Count number of reviews per movie
   SELECT Movie_ID, COUNT(*) AS ReviewCount 
   FROM Review 
   GROUP BY Movie_ID

--Find average rating per movie
   SELECT Movie_ID, AVG(Rating) AS AvgRating 
   FROM Review 
   GROUP BY Movie_ID

--Get the total number of favorites per movie
   SELECT Movie_ID, COUNT(*) AS FavoriteCount 
   FROM Favorite 
   GROUP BY Movie_ID

--Count how many notifications each user has received.
   SELECT UserID, COUNT(*) AS NotificationCount 
   FROM Notification 
   GROUP BY UserID

--Find users who have given the highest rating
   SELECT UserID, Movie_ID, Rating 
   FROM Review 
   WHERE Rating = (SELECT MAX(Rating) FROM Review)

--Find the user who has received the most notifications.
   SELECT TOP 1 UserID 
   FROM Notification 
   GROUP BY UserID 
   ORDER BY COUNT(*) DESC 

--Find movies that have received more than 5 reviews.
   SELECT Movie_ID 
   FROM Review 
   GROUP BY Movie_ID 
   HAVING COUNT(*) > 5

--List the coupons with the highest discount value
   SELECT * FROM Coupons 
   WHERE Discount_Amount = (SELECT MAX(Discount_Amount) FROM Coupons)

--Update review ratings below 3 to 3.0
   UPDATE Review 
   SET Rating = 3.0 
   WHERE Rating < 3.0
   

--Mark all expired coupons as inactive.
   UPDATE Coupons 
   SET Code = 'EXPIRED' 
   WHERE ExpiryDate < GETDATE()

--Change refund status from 'Pending' to 'Processed'
   UPDATE Refund
   SET RefundStatus = 'Processed' 
   WHERE RefundStatus = 'Pending'

--Delete all reviews with a rating below 2.
   DELETE FROM Review 
   WHERE Rating < 2.0

--Remove all expired coupons.
   DELETE FROM Coupons 
   WHERE ExpiryDate < GETDATE()

--Delete all failed refund transactions.
   DELETE FROM Refund 
   WHERE RefundStatus = 'Failed'

--Retrieve top 5 highest-rated movies.
   SELECT TOP 5 Movie_ID, AVG(Rating) AS AvgRating 
   FROM Review 
   GROUP BY Movie_ID 
   ORDER BY AvgRating DESC 

--Find the movie with the most reviews
   SELECT TOP 1 Movie_ID, COUNT(*) AS ReviewCount 
   FROM Review 
   GROUP BY Movie_ID 
   ORDER BY ReviewCount DESC;

--Find the total amount refunded so far.
   SELECT SUM(Amount) AS TotalRefunded 
   FROM Refund 
   WHERE RefundStatus = 'Processed';

--Get details of the last inserted review
   SELECT * FROM Review 
   ORDER BY Review_Date 
   DESC;

--Find the most used coupon.
   SELECT TOP 1 Code FROM Coupons 
   ORDER BY Discount_Amount 
   DESC;

--Retrieve the total number of reviews written each day.
   SELECT Review_Date, COUNT(*) AS ReviewCount 
   FROM Review 
   GROUP BY Review_Date 
   ORDER BY Review_Date DESC

--Find the most common refund amount.
   SELECT TOP 1 Amount, COUNT(*) AS Count 
   FROM Refund 
   GROUP BY Amount 
   ORDER BY Count DESC;

--Retrieve users who have both a review and a favorite movie.
   SELECT DISTINCT R.UserID 
   FROM Review R 
   INNER JOIN Favorite F ON R.UserID = F.UserID;

--Find the latest refund transaction.
   SELECT TOP 1 * FROM Refund 
   ORDER BY Processed_Date DESC;

--Get users who received failed notifications.
   SELECT DISTINCT UserID 
   FROM Notification 
   WHERE Status = 'Failed'

--Find movies that have never been reviewed.
   SELECT DISTINCT F.Movie_ID 
   FROM Favorite F 
   WHERE NOT EXISTS (SELECT 1 FROM Review R 
   WHERE R.Movie_ID = F.Movie_ID)

--Get the details of users who have marked the same movie as favorite multiple times.
   SELECT UserID, Movie_ID, COUNT(*) AS Count 
   FROM Favorite 
   GROUP BY UserID, Movie_ID 
   HAVING COUNT(*) > 1



--List movies that have an average rating of at least 4.0 and are marked as favorites.
   SELECT DISTINCT F.Movie_ID 
   FROM Favorite F 
   INNER JOIN (SELECT Movie_ID, AVG(Rating) AS AvgRating FROM Review GROUP BY Movie_ID HAVING AVG(Rating) >= 4.0) R 
   ON F.Movie_ID = R.Movie_ID;



--Upcoming vs Recently Released Movies
SELECT Title FROM Movies WHERE ReleaseDate > GETDATE()
UNION
SELECT Title FROM Movies 
WHERE ReleaseDate BETWEEN DATEADD(DAY, -30, GETDATE()) AND GETDATE();


--Movies both reviewed and marked as favorite by users
SELECT Movie_ID FROM Review
INTERSECT
SELECT Movie_ID FROM Favorite;


--Movies that have been reviewed but not marked as favorite
SELECT Movie_ID FROM Review
EXCEPT
SELECT Movie_ID FROM Favorite;

--Theaters with more than 1 screens
SELECT T.Theater_ID, T.T_Name, COUNT(S.ScreenID) AS TotalScreens
FROM Theaters T
JOIN Screens S ON T.Theater_ID = S.Theater_ID
GROUP BY T.Theater_ID, T.T_Name
HAVING COUNT(S.ScreenID) > 1;


--Users who have booked a seat for a specific movie
SELECT U.UserID, U.Name
FROM Users U
JOIN Booking B ON U.UserID = B.UserID
WHERE B.Movie_ID IN (SELECT Movie_ID FROM Movies WHERE Genre = 'Drama');


-- Movies with no bookings
SELECT Title FROM Movies M
WHERE NOT EXISTS (
    SELECT 1 FROM Booking B WHERE B.Movie_ID = M.Movie_ID
);



--Show users who have made a booking for the highest-rated movie
SELECT U.UserID, U.Name
FROM Users U
WHERE EXISTS (
    SELECT 1
    FROM Booking B
    JOIN Movies M ON B.Movie_ID = M.Movie_ID
    WHERE B.UserID = U.UserID
      AND M.Rating = (SELECT MAX(Rating) FROM Movies)
);




--List movies with average rating higher than the overall average
SELECT M.Title
FROM Movies M
WHERE (
    SELECT AVG(R.Rating)
    FROM Review R
    WHERE R.Movie_ID = M.Movie_ID
) > (
    SELECT AVG(Rating) FROM Review
);





