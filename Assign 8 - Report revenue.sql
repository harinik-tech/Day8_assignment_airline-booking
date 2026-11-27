WITH FlightRevenueReport AS (
    SELECT
        FlightID,
        PassengerName,
        Fare,

        RANK() OVER (
            PARTITION BY FlightID
            ORDER BY Fare DESC
        ) AS FareRank,

        DENSE_RANK() OVER (
            PARTITION BY FlightID
            ORDER BY Fare DESC
        ) AS DenseFareRank,

        SUM(Fare) OVER (
            PARTITION BY FlightID
            ORDER BY BookingID
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS RunningRevenue

    FROM Bookings
)

SELECT *
FROM FlightRevenueReport
ORDER BY FlightID, RunningRevenue;