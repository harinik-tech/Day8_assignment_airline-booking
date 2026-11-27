USE AirlineDB;

START TRANSACTION;

SELECT SeatStatus
FROM Seats
WHERE FlightID = 101
  AND SeatNo = 'A2'
FOR UPDATE;
INSERT INTO Bookings (PassengerName, FlightID, SeatNo, Fare)
VALUES ('Customer1', 101, 'A2', 6500);

UPDATE Seats
SET SeatStatus = 'BOOKED'
WHERE FlightID = 101
  AND SeatNo = 'A2';

COMMIT;
USE AirlineDB;

START TRANSACTION;

SELECT SeatStatus
FROM Seats
WHERE FlightID = 101
  AND SeatNo = 'A2'
FOR UPDATE;
ROLLBACK;