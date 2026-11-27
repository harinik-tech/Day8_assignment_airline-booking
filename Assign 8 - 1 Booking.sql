USE AirlineDB;

START TRANSACTION;

SELECT SeatStatus
FROM Seats
WHERE FlightID = 101
  AND SeatNo = 'A1'
FOR UPDATE;

INSERT INTO Bookings (PassengerName, FlightID, SeatNo, Fare)
VALUES ('Harini', 101, 'A1', 5500);

UPDATE Seats
SET SeatStatus = 'BOOKED'
WHERE FlightID = 101
  AND SeatNo = 'A1'
  AND SeatStatus = 'AVAILABLE';

COMMIT;

SELECT * FROM Seats
WHERE FlightID = 101 AND SeatNo = 'A1';

SELECT * FROM Bookings
WHERE FlightID = 101 AND SeatNo = 'A1';