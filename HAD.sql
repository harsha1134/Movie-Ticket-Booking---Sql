create database HAD_movie_booking
--user table
create table users(
		Userid			int					primary key,
		Name			varchar(30)			not null,
		Email			varchar(30)	unique	not null,
		Phone			varchar(30)			not null,
		User_Password	varchar(200)		not null,
);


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
(15, 'Manohar Rao', 'manohar.rao@apmail.com', '9876543224', 'Manohar@123'),
(16, 'Chaitanya Krishna', 'chaitanya.krishna@apmail.com', '9876543225', 'Chaitanya@123'),
(17, 'Vinay Kumar', 'vinay.kumar@apmail.com', '9876543226', 'Vinay@123'),
(18, 'Meghana Rani', 'meghana.rani@apmail.com', '9876543227', 'Meghana@123'),
(19, 'Siddharth Reddy', 'siddharth.reddy@apmail.com', '9876543228', 'Siddharth@123'),
(20, 'Lakshmi Narayana', 'lakshmi.narayana@apmail.com', '9876543229', 'Lakshmi@123');
delete from users

--movie table
create table Movies (
			Movie_ID		int			primary key,
			Title			varchar(30)	not null,			
			Genre			varchar(30)	not null, 
			Duration		int     	not null, 
			Language		varchar(30)	not null, 
			ReleaseDate		date		not null, 
			Rating			float check(rating between 1 and 10)		not null,
);
drop table movies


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
(15, 'Jai Hanuman', 'Mythological', 160, 'Telugu', '2025-09-12', 8.0),  
(16, 'The Lotus Pond', 'Drama', 130, 'Telugu', '2025-09-24', 7.4),  
(17, 'SYG - Sambarala Yeti Gattu', 'Comedy', 125, 'Telugu', '2025-09-25', 7.2),  
(18, 'Akhanda 2', 'Action, Fantasy', 150, 'Telugu', '2025-09-25', 8.2),  
(19, 'Guts', 'Action, Drama', 140, 'Telugu', '2025-09-30', 7.6),  
(20, 'Raja Saab', 'Drama', 135, 'Telugu', '2025-07-10', 7.5);  
delete from movies



--Theatres table
create table Theaters (
			TheaterID			int					primary key, 
			Name				varchar(50)			not null,
			Location			varchar(150)			not null, 
			Contact				varchar(50)			not null,
);


INSERT INTO Theaters (TheaterID, Name, Location, Contact) VALUES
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
(15, 'Mini Shiva Theater', 'Anantapur, Andhra Pradesh', '9865432115'),
(16, 'Siva Parvathi Theatre', 'Tenali, Andhra Pradesh', '9865432116'),
(17, 'Ravi Theatres', 'Machilipatnam, Andhra Pradesh', '9865432117'),
(18, 'Arjun Cinemas', 'Chittoor, Andhra Pradesh', '9865432118'),
(19, 'Sri Krishna Theatre', 'Srikakulam, Andhra Pradesh', '9865432119'),
(20, 'Balaji Theatre', 'Madanapalle, Andhra Pradesh', '9865432120');


--Screens table
create table Screens (
			ScreenID					int				primary key, 
			TheaterID					int				not null, 
			ScreenNumber				varchar(15)		not null, 
			SeatingCapacity				int				not null,
			FOREIGN KEY (TheaterID) REFERENCES Theaters(TheaterID) ON DELETE CASCADE
);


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
(15, 12, 'Screen 1', 200),
(16, 13, 'Screen 1', 220),
(17, 14, 'Screen 1', 190),
(18, 15, 'Screen 1', 180),
(19, 16, 'Screen 1', 230),
(20, 17, 'Screen 1', 250);

--Seats table
create table Seats (
			SeatID						int						primary key, 
			ScreenID					int						not null, 
			SeatNumber					varchar(15)				not null, 
			SeatType					varchar(15)				not null, 
			Price						float					not null,
			FOREIGN KEY (ScreenID) REFERENCES Screens(ScreenID) ON DELETE CASCADE
);
drop table seats


INSERT INTO Seats (SeatID, ScreenID, SeatNumber, SeatType, Price) VALUES
(1, 1, 'A1', 'Regular', 150.0),
(2, 1, 'A2', 'Regular', 150.0),
(3, 1, 'B1', 'Premium', 250.0),
(4, 1, 'B2', 'Premium', 250.0),
(5, 2, 'C1', 'Regular', 140.0),
(6, 2, 'C2', 'Regular', 140.0),
(7, 3, 'D1', 'VIP', 350.0),
(8, 3, 'D2', 'VIP', 350.0),
(9, 4, 'E1', 'Regular', 160.0),
(10, 4, 'E2', 'Regular', 160.0),
(11, 5, 'F1', 'Premium', 270.0),
(12, 5, 'F2', 'Premium', 270.0),
(13, 6, 'G1', 'Regular', 130.0),
(14, 6, 'G2', 'Regular', 130.0),
(15, 7, 'H1', 'VIP', 400.0),
(16, 7, 'H2', 'VIP', 400.0),
(17, 8, 'I1', 'Regular', 180.0),
(18, 8, 'I2', 'Regular', 180.0),
(19, 9, 'J1', 'Premium', 290.0),
(20, 9, 'J2', 'Premium', 290.0);

--Showtimes table
create table Showtimes (
			Showtime_ID		int 		primary key,	
			Movie_ID			int			not null, 
			TheaterID		int			not null, 
			ScreenID		int			not null, 
			ShowDate		date		not null, 
			ShowTime		time		not null,
			FOREIGN KEY (Movie_ID) REFERENCES Movies(Movie_ID) ,
			FOREIGN KEY (TheaterID) REFERENCES Theaters(TheaterID),
			FOREIGN KEY (ScreenID) REFERENCES Screens(ScreenID)
);
drop table Showtimes


INSERT INTO Showtimes VALUES
(1, 1, 1, 1, '2025-03-20', '10:00:00'),
(2, 1, 1, 2, '2025-03-20', '13:00:00'),
(3, 2, 2, 3, '2025-03-21', '15:30:00'),
(4, 3, 3, 4, '2025-03-21', '18:00:00'),
(5, 3, 3, 5, '2025-03-21', '21:00:00'),
(6, 4, 4, 6, '2025-03-22', '11:00:00'),
(7, 5, 5, 7, '2025-03-22', '14:30:00'),
(8, 5, 5, 8, '2025-03-22', '17:00:00'),
(9, 6, 6, 9, '2025-03-23', '19:30:00'),
(10, 7, 7, 10, '2025-03-23', '22:00:00'),
(11, 8, 8, 11, '2025-03-24', '12:00:00'),
(12, 9, 9, 12, '2025-03-24', '15:00:00'),
(13, 10, 10, 13, '2025-03-24', '18:30:00'),
(14, 11, 11, 14, '2025-03-25', '20:45:00'),
(15, 12, 12, 15, '2025-03-25', '09:00:00'),
(16, 13, 13, 16, '2025-03-26', '11:30:00'),
(17, 14, 14, 17, '2025-03-26', '14:00:00'),
(18, 15, 15, 18, '2025-03-27', '16:45:00'),
(19, 16, 16, 19, '2025-03-27', '19:15:00'),
(20, 17, 17, 20, '2025-03-28', '21:30:00');


Create table Booking (
	Booking_Id		int				primary key,
	movie_id		int				not null,
	UserID			int				not null, 
	ShowtimeID		int				not null, 
	BookingDate		date			not null, 
	TotalPrice		float			not null, 
	BookingStatus			varchar(30)		not null,
	FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
	FOREIGN KEY (userid) REFERENCES users(userid)	
);
drop table booking


--Booking Values
INSERT INTO Booking VALUES
(1, 1, 201, '2025-03-15', 120.00, 'Confirmed'),
(2, 2, 202, '2025-03-15', 145.00, 'Pending'),
(3, 3, 203, '2025-03-15', 125.00, 'Cancelled'),
(4, 4, 204, '2025-03-16', 150.00, 'Confirmed'),
(5, 5, 205, '2025-03-16', 170.00, 'Cancelled'),
(6, 6, 206, '2025-03-16', 140.00, 'Confirmed'),
(7, 7, 207, '2025-03-17', 160.00, 'Pending'),
(8, 8, 208, '2025-03-17', 150.00, 'Confirmed'),
(9, 9, 209, '2025-03-17', 200.00, 'Cancelled'),
(10, 0, 210, '2025-03-18', 250.00, 'Confirmed'),
(11, 11, 211, '2025-03-18', 180.00, 'Pending'),
(12, 12, 212, '2025-03-19', 120.00, 'Cancelled'),
(13, 13, 213, '2025-03-19', 160.00, 'Confirmed'),
(14, 14, 214, '2025-03-20', 170.00, 'Confirmed'),
(15, 15, 215, '2025-03-20', 170.00, 'Pending'),
(16, 16, 216, '2025-03-20', 200.00, 'Confirmed'),
(17, 17, 217, '2025-03-21', 150.00, 'Pending'),
(18, 18, 218, '2025-03-21', 200.00, 'Confirmed'),
(19, 19, 219, '2025-03-22', 180.00, 'Pending'),
(20, 20, 220, '2025-03-23', 200.00, 'Confirmed');



--BookedSeats table
Create table BookedSeats (
	BookedSeatID	int				primary key, 
	BookingID		int				not null, 
	SeatID			int				not null,
	FOREIGN KEY (Booking_ID) REFERENCES Booking(Booking_ID),
    FOREIGN KEY (SeatID) REFERENCES Seats(SeatID)
);
drop table BookedSeats

--BookedSeats Values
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
(15, 15, 15),
(16, 16, 16),
(17, 17, 17),
(18, 18, 18),
(19, 19, 19),
(20, 20, 20);


--Payments table
Create table Payments (
	PaymentID		int				primary key, 
	BookingID		int				not null, 
	Amount			float			not null, 
	PaymentMethod	varchar(30)		not null, 
	PaymentStatus	varchar(30)		not null, 
	TransactionDate	date			not null,
	FOREIGN KEY (BookingID) REFERENCES Booking(BookingID)
);
drop table Payments

--Payments Values
INSERT INTO Payments VALUES
(1, 1, 120.00, 'Credit Card', 'Success', '2025-03-15'),
(2, 2, 145.00, 'Debit Card', 'Pending', '2025-03-15'),
(3, 3, 125.00, 'PayPal', 'Cancelled', '2025-03-15'),
(4, 4, 150.00, 'Credit Card', 'Success', '2025-03-16'),
(5, 5, 170.00, 'Debit Card', 'Cancelled', '2025-03-16'),
(6, 6, 140.00, 'Bank Transfer', 'Success', '2025-03-16'),
(7, 7, 160.00, 'PayPal', 'Pending', '2025-03-17'),
(8, 8, 150.00, 'Credit Card', 'Success', '2025-03-17'),
(9, 9, 200.00, 'Debit Card', 'Cancelled', '2025-03-17'),
(10, 10, 250.00, 'Bank Transfer', 'Success', '2025-03-18'),
(11, 11, 180.00, 'Credit Card', 'Pending', '2025-03-18'),
(12, 12, 120.00, 'Debit Card', 'Cancelled', '2025-03-19'),
(13, 13, 160.00, 'PayPal', 'Success', '2025-03-19'),
(14, 14, 170.00, 'Credit Card', 'Success', '2025-03-20'),
(15, 15, 170.00, 'Debit Card', 'Pending', '2025-03-20'),
(16, 16, 200.00, 'Bank Transfer', 'Success', '2025-03-20'),
(17, 17, 150.00, 'PayPal', 'Pending', '2025-03-21'),
(18, 18, 200.00, 'Credit Card', 'Success', '2025-03-21'),
(19, 19, 180.00, 'Debit Card', 'Pending', '2025-03-22'),
(20, 20, 200.00, 'Bank Transfer', 'Success', '2025-03-23');



--Discounts table
Create table Discounts (
	DiscountID		int				primary key, 
	Code			varchar(30)		not null, 
	DiscountPercentage		float			not null, 
	ExpiryDate		date			not null,
);


--Discounts Values
INSERT INTO Discounts VALUES
(1, 'DISC10', 10.0, '2025-03-15'),
(2, 'SPRING15', 15.0, '2025-03-15'),
(3, 'SAVE20', 20.0, '2025-03-15'),
(4, 'HOLIDAY10', 10.0, '2025-03-16'),
(5, 'TRAVEL5', 5.0, '2025-03-16'),
(6, 'VIP20', 20.0, '2025-03-16'),
(7, 'NEWYEAR15', 15.0, '2025-03-17'),
(8, 'WEEKEND10', 10.0, '2025-03-17'),
(9, 'FESTIVE25', 25.0, '2025-03-17'),
(10, 'WINTER10', 10.0, '2025-03-18'),
(11, 'HOTDEAL5', 5.0, '2025-03-18'),
(12, 'SUMMER20', 20.0, '2025-03-19'),
(13, 'DISCOUNT15', 15.0, '2025-03-19'),
(14, 'BLACKFRIDAY30', 30.0, '2025-03-20'),
(15, 'SUPER10', 10.0, '2025-03-20'),
(16, 'FLASH25', 25.0, '2025-03-20'),
(17, 'GIFT15', 15.0, '2025-03-21'),
(18, 'WEEKEND20', 20.0, '2025-03-21'),
(19, 'EXCLUSIVE10', 10.0, '2025-03-22'),
(20, 'EARLYBIRD5', 5.0, '2025-03-23');



--AppliedDiscounts table
Create table AppliedDiscounts (
	AppliedDiscountID	int			primary key, 
	BookingID			int			not null, 
	DiscountID			int			not null,
	FOREIGN KEY (BookingID) REFERENCES Booking(BookingID),
    FOREIGN KEY (DiscountID) REFERENCES Discounts(DiscountID)
);
drop table AppliedDiscounts

--AppliedDiscounts Values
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
(15, 15, 15),
(16, 16, 16),
(17, 17, 17),
(18, 18, 18),
(19, 19, 19),
(20, 20, 20);


-- Review Table
CREATE TABLE Review (
    Review_ID   INT PRIMARY KEY,
    User_ID     INT NOT NULL,
    Movie_ID    INT NOT NULL,
    Rating      FLOAT NOT NULL,
    Comment     VARCHAR(255) NOT NULL,
    Review_Date DATE NOT NULL
);

INSERT INTO Review VALUES
(1, 101, 501, 4.5, 'Amazing movie!', '2024-03-01'),
(2, 102, 502, 3.0, 'Decent but slow.', '2024-03-02'),
(3, 103, 503, 4.0, 'Loved the action scenes!', '2024-03-03'),
(4, 104, 504, 2.5, 'Not my type of movie.', '2024-03-04'),
(5, 105, 505, 5.0, 'Best movie of the year!', '2024-03-05'),
(6, 106, 506, 3.5, 'Could have been better.', '2024-03-06'),
(7, 107, 507, 4.2, 'Great performance by actors.', '2024-03-07'),
(8, 108, 508, 2.8, 'Too predictable.', '2024-03-08'),
(9, 109, 509, 4.7, 'Highly recommended!', '2024-03-09'),
(10, 110, 510, 3.9, 'Good but a bit long.', '2024-03-10'),
(11, 111, 511, 4.6, 'Loved the cinematography.', '2024-03-11'),
(12, 112, 512, 3.3, 'Good but overhyped.', '2024-03-12'),
(13, 113, 513, 4.8, 'Brilliant storytelling.', '2024-03-13'),
(14, 114, 514, 2.0, 'Weak script.', '2024-03-14'),
(15, 115, 515, 5.0, 'Absolute masterpiece!', '2024-03-15');

-- Favorites Table
CREATE TABLE Favorite (
    Favorite_ID INT PRIMARY KEY,
    User_ID     INT NOT NULL,
    Movie_ID    INT NOT NULL,
	FOREIGN KEY	(movie_id) references movies(movie_id)
);
drop table Favorite


INSERT INTO Favorite VALUES
(1, 101, 501),
(2, 102, 502),
(3, 103, 503),
(4, 104, 504),
(5, 105, 505),
(6, 106, 506),
(7, 107, 507),
(8, 108, 508),
(9, 109, 509),
(10, 110, 510),
(11, 111, 511),
(12, 112, 512),
(13, 113, 513),
(14, 114, 514),
(15, 115, 515);

-- Admins Table
CREATE TABLE Admin (
    Admin_ID  INT PRIMARY KEY,
    Name      VARCHAR(50) NOT NULL,
    Email     VARCHAR(50) NOT NULL ,
    Phone     VARCHAR(15) NOT NULL,
    Password  VARCHAR(255) NOT NUll
);

INSERT INTO Admin VALUES
(1, 'Alice', 'alice@example.com', '1234567890', 'securepass1'),
(2, 'Bob', 'bob@example.com', '0987654321', 'securepass2'),
(3, 'Charlie', 'charlie@example.com', '1122334455', 'securepass3'),
(4, 'David', 'david@example.com', '2233445566', 'securepass4'),
(5, 'Eve', 'eve@example.com', '3344556677', 'securepass5'),
(6, 'Frank', 'frank@example.com', '4455667788', 'securepass6'),
(7, 'Grace', 'grace@example.com', '5566778899', 'securepass7'),
(8, 'Hank', 'hank@example.com', '6677889900', 'securepass8'),
(9, 'Ivy', 'ivy@example.com', '7788990011', 'securepass9'),
(10, 'Jack', 'jack@example.com', '8899001122', 'securepass10'),
(11, 'Kate', 'kate@example.com', '9900112233', 'securepass11'),
(12, 'Leo', 'leo@example.com', '0011223344', 'securepass12'),
(13, 'Mia', 'mia@example.com', '1122334455', 'securepass13'),
(14, 'Nina', 'nina@example.com', '2233445566', 'securepass14'),
(15, 'Oscar', 'oscar@example.com', '3344556677', 'securepass15');
	
-- Coupons Table
CREATE TABLE Coupons (
    Coupon_ID       INT PRIMARY KEY,
    Code            VARCHAR(20) NOT NULL UNIQUE,
    Discount_Amount INT NOT NULL,
    ExpiryDate      DATE NOT NULL
);


INSERT INTO Coupons VALUES
(1, 'SAVE10', 99, '2024-06-30'),
(2, 'OFFER20', 199, '2024-07-15'),
(3, 'DISCOUNT30', 299, '2024-08-01'),
(4, 'PROMO40', 399, '2024-09-10'),
(5, 'WELCOME50', 499, '2024-10-05'),
(6, 'HOLIDAY60', 49, '2024-11-25'),
(7, 'NEWYEAR70', 119, '2025-01-01'),
(8, 'FEB80', 159, '2025-02-14'),
(9, 'SPRING90', 89, '2025-03-20'),
(10, 'SUMMER100', 219, '2025-04-30'),
(11, 'FALL110', 189, '2025-05-15'),
(12, 'WINTER120', 169, '2025-06-10'),
(13, 'VIP130', 139, '2025-07-25'),
(14, 'MEGA140', 79, '2025-08-30'),
(15, 'EXTRA150', 29, '2025-09-05');

-- Notification Table
CREATE TABLE Notification (
    Notification_ID  INT PRIMARY KEY,
    User_ID          INT NOT NULL,
    Message          VARCHAR(255) NOT NULL,
    Created_At       DATETIME NOT NULL,
    Status           VARCHAR(30) NOT NULL
);


INSERT INTO Notification VALUES
(1, 101, 'Your ticket has been confirmed!', '2024-03-01 10:30:00', 'Sent'),
(2, 102, 'Your payment was successful.', '2024-03-02 12:15:00', 'Sent'),
(3, 103, 'Movie starts in 30 minutes!', '2024-03-03 18:45:00', 'Sent'),
(4, 104, 'Your refund request is being processed.', '2024-03-04 14:20:00', 'Pending'),
(5, 105, 'Your coupon code has been applied.', '2024-03-05 09:10:00', 'Sent'),
(6, 106, 'New movie releases this weekend!', '2024-03-06 17:00:00', 'Sent'),
(7, 107, 'Reminder: Show starts in 1 hour.', '2024-03-07 19:30:00', 'Sent'),
(8, 108, 'Your profile has been updated.', '2024-03-08 11:45:00', 'Sent'),
(9, 109, 'Payment failed. Please try again.', '2024-03-09 15:05:00', 'Failed'),
(10, 110, 'Your favorite movie is now available!', '2024-03-10 13:25:00', 'Sent'),
(11, 111, 'Your ticket has been canceled.', '2024-03-11 08:40:00', 'Sent'),
(12, 112, 'New offers are available!', '2024-03-12 16:10:00', 'Sent'),
(13, 113, 'Your movie rating has been recorded.', '2024-03-13 20:50:00', 'Sent'),
(14, 114, 'Update your account for better security.', '2024-03-14 07:30:00', 'Sent'),
(15, 115, 'Your refund has been processed successfully.', '2024-03-15 18:15:00', 'Completed');

-- Refunds Table
CREATE TABLE Refund (
    Refund_ID       INT PRIMARY KEY,
    Payment_ID      INT NOT NULL,
    Amount          FLOAT NOT NULL,
    RefundStatus    VARCHAR(30) NOT NULL,
    Processed_Date  DATE NOT NULL
);


INSERT INTO Refund VALUES
(1, 1001, 159, 'Processed', '2024-03-01'),
(2, 1002, 120, 'Pending', '2024-03-02'),
(3, 1003, 200, 'Processed', '2024-03-03'),
(4, 1004, 999, 'Failed', '2024-03-04'),
(5, 1005, 250, 'Processed', '2024-03-05'),
(6, 1006, 185, 'Pending', '2024-03-06'),
(7, 1007, 300, 'Processed', '2024-03-07'),
(8, 1008, 149, 'Failed', '2024-03-08'),
(9, 1009, 220, 'Processed', '2024-03-09'),
(10, 1010, 110, 'Pending', '2024-03-10'),
(11, 1011, 199, 'Processed', '2024-03-11'),
(12, 1012, 239, 'Failed', '2024-03-12'),
(13, 1013, 279, 'Processed', '2024-03-13'),
(14, 1014, 165, 'Pending', '2024-03-14'),
(15, 1015, 1000, 'Processed', '2024-03-15');

--Queries
--1Retrieve all bookings made in the last 7 days.	
SELECT * FROM Booking
WHERE BookingDate >= DATEADD(DAY, -7, GETDATE());


--Find the total revenue for each movie.	
SELECT m.Title, 
SUM(b.AmountPaid) AS TotalRevenue 
FROM Movies m JOIN Booking b ON m.MovieID = b.MovieID 
GROUP BY m.Title 
ORDER BY TotalRevenue DESC;


--Find all movies booked by a specific user (replace UserID with actual ID).	
SELECT m.Title, b.BookingDate 
FROM Movies m JOIN Booking b ON m.MovieID = b.MovieID 
WHERE b.UserID = 101;


--Count the number of bookings per day for the last month.	
SELECT CAST(BookingDate AS DATE) AS BookingDay, 
COUNT(*) AS TotalBookings FROM Booking 
WHERE BookingDate >= DATEADD(MONTH, -1, GETDATE()) 
GROUP BY CAST(BookingDate AS DATE) ORDER BY BookingDay DESC;


--Find movies that have never been booked.	
SELECT m.Title FROM Movies m LEFT JOIN Booking b ON m.MovieID = b.MovieID 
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
SELECT u.UserID, u.Name, COUNT(b.BookingID) AS TotalBookings 
FROM Users u LEFT JOIN Bookings b ON u.UserID = b.UserID 
GROUP BY u.UserID, u.Name ORDER BY TotalBookings DESC;


--Find movies playing in at least two different cities.	
SELECT m.Title, COUNT(DISTINCT t.City) AS CityCount 
FROM Movies m JOIN Screens s ON m.MovieID = s.MovieID JOIN Theaters t ON s.TheaterID = t.TheaterID 
GROUP BY m.Title HAVING COUNT(DISTINCT t.City) > 1;


--Find the most frequently booked seats.	
SELECT SeatNumber, COUNT(*) AS BookingCount 
FROM Bookings GROUP BY SeatNumber 
ORDER BY BookingCount DESC;


--Identify users who have not made any bookings.	
SELECT u.UserID, u.Name 
FROM Users u LEFT JOIN Bookings b ON u.UserID = b.UserID 
WHERE b.BookingID IS NULL;


--Find the total earnings of each theater.	
SELECT t.Name, SUM(b.AmountPaid) AS TotalEarnings 
FROM Theaters t JOIN Screens s ON t.TheaterID = s.TheaterID JOIN Bookings b ON s.ScreenID = b.ScreenID 
GROUP BY t.Name;


--Retrieve the first and last booking date of each user.	
SELECT UserID, MIN(BookingDate) AS FirstBooking, 
MAX(BookingDate) AS LastBooking 
FROM Booking GROUP BY UserID;



--Show the most popular movie genre based on bookings.	
SELECT m.Genre, COUNT(b.BookingID) AS TotalBookings 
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
SELECT m.Title, COUNT(b.BookingID) AS TotalBookings 
FROM Movies m LEFT JOIN Bookings b ON m.MovieID = b.MovieID 
GROUP BY m.Title ORDER BY TotalBookings DESC;


--Retrieve users and the total amount spent on bookings.	
SELECT u.Name, SUM(b.AmountPaid) AS TotalSpent 
FROM Users u JOIN Bookings b ON u.UserID = b.UserID 
GROUP BY u.Name ORDER BY TotalSpent DESC;


--Find the number of screens available in each theater.	
SELECT t.Name, COUNT(s.ScreenID) AS TotalScreens 
FROM Theaters t JOIN Screens s ON t.TheaterID = s.TheaterID GROUP BY t.Name;


--Identify the busiest booking day of the week.	
SELECT DATENAME(WEEKDAY, BookingDate) AS Weekday, 
COUNT(*) AS TotalBookings FROM Bookings 
GROUP BY DATENAME(WEEKDAY, BookingDate) 
ORDER BY TotalBookings DESC;


--List bookings made between two specific times of the day.	
SELECT * FROM Bookings 
WHERE CAST(BookingDate AS TIME) BETWEEN '10:00:00' AND '15:00:00';


--Get total seats booked per movie.	
SELECT m.Title, COUNT(b.SeatNumber) AS TotalSeatsBooked 
FROM Movies m JOIN Bookings b ON m.MovieID = b.MovieID 
GROUP BY m.Title;


--Find the city with the highest number of bookings.	
SELECT t.City, COUNT(b.BookingID) AS TotalBookings 
FROM Theaters t JOIN Screens s ON t.TheaterID = s.TheaterID JOIN Bookings b ON s.ScreenID = b.ScreenID 
GROUP BY t.City ORDER BY TotalBookings DESC;


--Retrieve movies where more than 80% of seats are booked.	
SELECT m.Title, COUNT(b.SeatNumber) * 100.0 / SUM(s.SeatingCapacity) AS BookingPercentage 
FROM Movies m JOIN Screens s ON m.MovieID = s.MovieID JOIN Bookings b ON s.ScreenID = b.ScreenID 
GROUP BY m.Title, s.SeatingCapacity HAVING COUNT(b.SeatNumber) * 100.0 / SUM(s.SeatingCapacity) > 80;


--List theaters and their total earnings exceeding $10,000.	
SELECT t.Name, SUM(b.AmountPaid) AS TotalEarnings 
FROM Theaters t JOIN Screens s ON t.TheaterID = s.TheaterID JOIN Bookings b ON s.ScreenID = b.ScreenID 
GROUP BY t.Name HAVING SUM(b.AmountPaid) > 10000;


--Find duplicate bookings for the same user and movie.	
SELECT UserID, MovieID, COUNT(*) AS DuplicateCount 
FROM Bookings 
GROUP BY UserID, MovieID HAVING COUNT(*) > 1;


--Retrieve users and their last booking date.	
SELECT UserID, MAX(BookingDate) AS LastBookingDate 
FROM Booking GROUP BY User_ID;


--Get the percentage of total bookings for each movie.	
SELECT m.Title, 
COUNT(b.BookingID) * 100.0 / (SELECT COUNT(*) FROM Booking) AS BookingPercentage 
FROM Movies m LEFT JOIN Booking b ON m.Movie_ID = b.Movie_ID GROUP BY m.Title;



SELECT s.ScreenID, s.ScreenNumber, t.Name AS TheaterName 
FROM Screens s 
JOIN Theaters t ON s.TheaterID = t.TheaterID;