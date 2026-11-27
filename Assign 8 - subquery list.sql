SELECT
    B1.FlightID,
    B1.PassengerName,
    B1.Fare
FROM Bookings B1
WHERE B1.Fare > (
    SELECT AVG(B2.Fare)
    FROM Bookings B2
    WHERE B2.FlightID = B1.FlightID
);