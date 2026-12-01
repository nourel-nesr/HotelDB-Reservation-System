USE HotelDB_Test;
GO

-- ORDER BY (10)
SELECT TypeID, TypeName, Capacity, PricePerNight
FROM ROOM_TYPE
ORDER BY PricePerNight DESC;

SELECT RoomNumber, Floors, Status, TypeID
FROM ROOM
ORDER BY Floors, RoomNumber;

SELECT GuestID, FirstName, LastName, Nationality
FROM GUEST
ORDER BY LastName, FirstName;

SELECT GuestID, Phone
FROM GUEST_PHONE
ORDER BY GuestID, Phone;

SELECT GuestID, Email
FROM GUEST_EMAIL
ORDER BY Email;

SELECT ReservationID, GuestID, RoomNumber, CheckInDate, CheckOutDate, Status
FROM RESERVATION
ORDER BY CheckInDate DESC;

SELECT StaffID, FullName, Role, HireDate
FROM STAFF
ORDER BY HireDate DESC;

SELECT StaffID, Phone
FROM STAFF_PHONE
ORDER BY StaffID DESC;

SELECT ServiceID, ServiceName, Category, Price
FROM SERVICE
ORDER BY Price ASC;

SELECT ReservationID, ServiceID, UsageDate, Quantity
FROM SERVICE_USAGE
ORDER BY UsageDate, ReservationID;

-- WHERE (10)
SELECT TypeID, TypeName, PricePerNight
FROM ROOM_TYPE
WHERE PricePerNight > 3000;

SELECT RoomNumber, Floors, Status, TypeID
FROM ROOM
WHERE Status = 'Available' AND Floors = 2;

SELECT GuestID, FirstName, LastName, Nationality
FROM GUEST
WHERE Nationality IN ('Saudi', 'Jordanian', 'Sudanese');

SELECT GuestID, Phone
FROM GUEST_PHONE
WHERE GuestID = 1;

SELECT GuestID, Email
FROM GUEST_EMAIL
WHERE GuestID > 20;

SELECT ReservationID, GuestID, RoomNumber, Status, StaffID
FROM RESERVATION
WHERE StaffID IS NULL;

SELECT StaffID, FullName, Role, Salary
FROM STAFF
WHERE Salary BETWEEN 7000 AND 9000;

SELECT StaffID, Phone
FROM STAFF_PHONE
WHERE StaffID NOT IN (1, 2);

SELECT ServiceID, ServiceName, Category, Price
FROM SERVICE
WHERE Category = 'Food' OR Category = 'Tours';

SELECT ReservationID, ServiceID, UsageDate, Quantity
FROM SERVICE_USAGE
WHERE Quantity > 1;

-- LIKE (5)
SELECT TypeID, TypeName, PricePerNight
FROM ROOM_TYPE
WHERE TypeName LIKE '%Suite%';

SELECT GuestID, FirstName, LastName
FROM GUEST
WHERE FirstName LIKE 'A%';

SELECT GuestID, Email
FROM GUEST_EMAIL
WHERE Email LIKE '%@gmail.com';

SELECT GuestID, Phone
FROM GUEST_PHONE
WHERE Phone LIKE '010%';

SELECT ServiceID, ServiceName, Price
FROM SERVICE
WHERE ServiceName LIKE '%Spa%';

-- JOINS (4)
SELECT r.RoomNumber, r.Floors, r.Status,
       res.ReservationID, res.CheckInDate, res.CheckOutDate
FROM ROOM r
LEFT JOIN RESERVATION res ON r.RoomNumber = res.RoomNumber
ORDER BY r.RoomNumber;

SELECT res.ReservationID, g.FirstName, g.LastName,
       res.CheckInDate, res.CheckOutDate, res.Status
FROM GUEST g
INNER JOIN RESERVATION res ON g.GuestID = res.GuestID
ORDER BY res.ReservationID;

SELECT s.StaffID, s.FullName, s.Role,
       res.ReservationID, res.Status
FROM STAFF s
FULL OUTER JOIN RESERVATION res ON s.StaffID = res.StaffID
ORDER BY s.StaffID, res.ReservationID;

SELECT s.ServiceID, s.ServiceName, s.Category,
       su.ReservationID, su.UsageDate, su.Quantity
FROM SERVICE_USAGE su
RIGHT JOIN SERVICE s ON su.ServiceID = s.ServiceID
ORDER BY s.ServiceID;

-- AGGREGATES (5)
SELECT AVG(PricePerNight) AS AvgPricePerNight
FROM ROOM_TYPE;

SELECT COUNT(*) AS TotalGuests
FROM GUEST;

SELECT MIN(Salary) AS LowestSalary
FROM STAFF;

SELECT MAX(CheckOutDate) AS LatestCheckOut
FROM RESERVATION;

SELECT SUM(Quantity) AS TotalServicesUsed
FROM SERVICE_USAGE;
GO