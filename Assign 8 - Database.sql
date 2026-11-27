CREATE DATABASE AirlineDB;
USE AirlineDB;
CREATE TABLE Flights (
    FlightID INT PRIMARY KEY,
    FlightNo VARCHAR(20),
    Source VARCHAR(50),
    Destination VARCHAR(50)
);
CREATE TABLE Seats (
    FlightID INT,
    SeatNo VARCHAR(10),
    SeatStatus VARCHAR(20) DEFAULT 'AVAILABLE',
    PRIMARY KEY (FlightID, SeatNo),
    FOREIGN KEY (FlightID) REFERENCES Flights(FlightID)
);
CREATE TABLE Bookings (
    BookingID INT PRIMARY KEY AUTO_INCREMENT,
    PassengerName VARCHAR(100),
    FlightID INT,
    SeatNo VARCHAR(10),
    Fare DECIMAL(10,2),
    BookingDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (FlightID, SeatNo)
        REFERENCES Seats(FlightID, SeatNo)
);
INSERT INTO Flights VALUES
(101, 'AI101', 'Chennai', 'Delhi'),
(102, 'AI102', 'Chennai', 'Mumbai');

INSERT INTO Seats (FlightID, SeatNo, SeatStatus) VALUES
(101, 'A1', 'AVAILABLE'),
(101, 'A2', 'AVAILABLE'),
(101, 'A3', 'AVAILABLE'),
(101, 'A4', 'AVAILABLE'),
(102, 'B1', 'AVAILABLE'),
(102, 'B2', 'AVAILABLE'),
(102, 'B3', 'AVAILABLE');

INSERT INTO Bookings (PassengerName, FlightID, SeatNo, Fare) VALUES
('Arun', 101, 'A2', 5000),
('Bala', 101, 'A3', 6000),
('Charan', 101, 'A4', 6000),
('Divya', 102, 'B2', 4500),
('Ezhil', 102, 'B3', 7000);