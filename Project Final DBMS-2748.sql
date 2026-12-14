-- ============================================================
-- Bangladesh Load-shedding & Power Outage Tracker
-- SQL Server (SSMS 22) | 8 Tables | 40 Queries
-- ============================================================
USE master;
GO
IF DB_ID('Bangladesh Load-shedding & Power Outage Tracker') IS NOT NULL
BEGIN
    ALTER DATABASE [Bangladesh Load-shedding & Power Outage Tracker] SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE [Bangladesh Load-shedding & Power Outage Tracker];
END
GO

-- 1. Create Database
CREATE DATABASE [Bangladesh Load-shedding & Power Outage Tracker];
GO

-- 2. Select Database
USE [Bangladesh Load-shedding & Power Outage Tracker];
GO


-- 3. Create Tables (Areas, Power_Stations, Customers, Electricity_Bills, Bill_Payments, Outages, Loadshedding_Schedule, Complaints)
CREATE TABLE Areas (
    area_id INT PRIMARY KEY,
    district VARCHAR(30),
    upazila VARCHAR(30),
    area_name VARCHAR(40)
);

CREATE TABLE Power_Stations (
    station_id INT PRIMARY KEY,
    station_name VARCHAR(50),
    location VARCHAR(30),
    capacity_mw INT
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(40),
    address VARCHAR(80),
    meter_number VARCHAR(20),
    area_id INT FOREIGN KEY REFERENCES Areas(area_id),
    station_id INT FOREIGN KEY REFERENCES Power_Stations(station_id),
    connection_date DATE
);

CREATE TABLE Electricity_Bills (
    bill_id INT PRIMARY KEY,
    customer_id INT FOREIGN KEY REFERENCES Customers(customer_id),
    bill_month DATE,
    units_used INT,
    bill_amount DECIMAL(10,2),
    bill_status VARCHAR(10)
);

CREATE TABLE Bill_Payments (
    payment_id INT PRIMARY KEY,
    bill_id INT FOREIGN KEY REFERENCES Electricity_Bills(bill_id),
    customer_id INT FOREIGN KEY REFERENCES Customers(customer_id),
    payment_date DATE,
    amount_paid DECIMAL(10,2),
    payment_method VARCHAR(20),
    remarks VARCHAR(40)
);

CREATE TABLE Outages (
    outage_id INT PRIMARY KEY,
    area_id INT FOREIGN KEY REFERENCES Areas(area_id),
    station_id INT FOREIGN KEY REFERENCES Power_Stations(station_id),
    start_time DATETIME,
    restoration_time DATETIME,
    duration_min INT,
    cause VARCHAR(30)
);

CREATE TABLE Loadshedding_Schedule (
    schedule_id INT PRIMARY KEY,
    area_id INT FOREIGN KEY REFERENCES Areas(area_id),
    schedule_day VARCHAR(10),
    start_time TIME,
    end_time TIME
);

CREATE TABLE Complaints (
    complaint_id INT PRIMARY KEY,
    customer_id INT FOREIGN KEY REFERENCES Customers(customer_id),
    outage_id INT FOREIGN KEY REFERENCES Outages(outage_id),
    complaint_text VARCHAR(100),
    complaint_date DATE,
    status VARCHAR(15)
);
GO


-- 4. Alter Table: add NID Number column to Customers
ALTER TABLE Customers ADD nid_number VARCHAR(20);
GO


-- 5. Drop Table: delete a wrongly created table completely
CREATE TABLE Temp_Wrong_Table (id INT, note VARCHAR(50));
DROP TABLE Temp_Wrong_Table;
GO


-- 6. Truncate Table: delete all test records but keep the table
CREATE TABLE Test_Outage_Log (log_id INT, note VARCHAR(50));
INSERT INTO Test_Outage_Log VALUES (1, 'test 1'), (2, 'test 2'), (3, 'test 3');
SELECT * FROM Test_Outage_Log;
TRUNCATE TABLE Test_Outage_Log;
SELECT * FROM Test_Outage_Log;
DROP TABLE Test_Outage_Log;
GO


-- 7. Insert Values (4 rows in each table)
INSERT INTO Areas
VALUES
(1, 'Dhaka',      'Mirpur',  'Mirpur-10'),
(2, 'Dhaka',      'Uttara',  'Uttara Sector-7'),
(3, 'Chattogram', 'Kotwali', 'Agrabad'),
(4, 'Rajshahi',   'Boalia',  'Boalia');

INSERT INTO Power_Stations
VALUES
(1, 'Ghorashal Power Station',   'Narsingdi',   950),
(2, 'Siddhirganj Power Station', 'Narayanganj', 335),
(3, 'Sikalbaha Power Plant',     'Chattogram',  225),
(4, 'Bheramara Power Station',   'Kushtia',     360);

INSERT INTO Customers
VALUES
(1, 'Rahim Uddin',    'House 10, Mirpur-10, Dhaka',  'MTR-1001', 1, 1, '2020-03-15', '1990123456789'),
(2, 'Nusrat Jahan',   'Flat 3B, Mirpur-10, Dhaka',   'MTR-1002', 1, 1, '2021-01-20', '1995123456781'),
(3, 'Tanvir Ahmed',   'Road 4, Agrabad, Chattogram', 'MTR-1003', 3, 3, '2018-11-30', '1992123456783'),
(4, 'Farhana Yasmin', 'Boalia Bazar, Rajshahi',      'MTR-1004', 4, 4, '2020-09-09', '1993123456785');

INSERT INTO Electricity_Bills
VALUES
(1, 1, '2026-11-01', 320, 3100.00, 'Unpaid'),
(2, 2, '2026-11-01', 120,  850.00, 'Paid'),
(3, 3, '2026-11-01', 210, 1900.00, 'Unpaid'),
(4, 1, '2026-10-01', 280, 2600.00, 'Paid');

INSERT INTO Bill_Payments
VALUES
(1, 2, 2, '2026-11-06',  850.00, 'Nagad', 'Full Payment'),
(2, 4, 1, '2026-10-12', 2600.00, 'bKash', 'Full Payment'),
(3, 1, 1, '2026-11-09', 1000.00, 'Cash',  'Partial Payment'),
(4, 3, 3, '2026-11-10',  500.00, 'Cash',  'Partial Payment');

INSERT INTO Outages
VALUES
(1, 1, 1, '2026-11-01T14:00:00', '2026-11-01T15:30:00',  90,   'Load-shedding'),
(2, 1, 1, '2026-11-03T19:00:00', NULL,                   NULL, 'Overload'),
(3, 2, 2, '2026-11-02T09:15:00', '2026-11-02T12:15:00', 180,   'Cable Fault'),
(4, 3, 3, '2026-11-04T20:30:00', '2026-11-04T23:30:00', 180,   'Storm');

INSERT INTO Loadshedding_Schedule
VALUES
(1, 1, 'Saturday', '14:00', '15:00'),
(2, 2, 'Saturday', '18:00', '19:00'),
(3, 3, 'Monday',   '12:00', '13:30'),
(4, 4, 'Tuesday',  '15:00', '16:30');

INSERT INTO Complaints
VALUES
(1, 1, 1,    'Frequent load-shedding in the afternoon', '2026-11-01', 'Resolved'),
(2, 3, 4,    'Power gone after storm',                  '2026-11-04', 'Pending'),
(3, 3, 4,    'Still no power, please check urgently',   '2026-11-05', 'In Progress'),
(4, 2, NULL, 'Wrong bill amount received this month',   '2026-11-10', 'Pending');
GO


-- 8. SELECT: view customer name, meter number, bills and outage history
SELECT customer_name, meter_number FROM Customers;
SELECT * FROM Electricity_Bills;
SELECT * FROM Outages;

-- 9. SELECT DISTINCT: unique district names without duplicates
SELECT DISTINCT district FROM Areas;

-- 10. WHERE: find bills of a specific customer ID
SELECT * FROM Electricity_Bills WHERE customer_id = 1;


-- 11. AND: unpaid bills of more than 2000 taka
SELECT * FROM Electricity_Bills
WHERE bill_amount > 2000 AND bill_status = 'Unpaid';

-- 12. OR: outage reports of Dhaka or Rajshahi
SELECT outage_id, district, area_name, cause
FROM Outages, Areas
WHERE Outages.area_id = Areas.area_id
AND (district = 'Dhaka' OR district = 'Rajshahi');

-- 13. NOT: exclude Paid bills, show only Unpaid
SELECT * FROM Electricity_Bills WHERE NOT bill_status = 'Paid';

-- 14. BETWEEN: outages within a date range and bills between 1000 and 3000 taka
SELECT * FROM Outages
WHERE start_time BETWEEN '2026-11-02T00:00:00' AND '2026-11-06T23:59:59';
SELECT * FROM Electricity_Bills WHERE bill_amount BETWEEN 1000 AND 3000;

-- 15. IN: areas of Dhaka, Chattogram and Rajshahi
SELECT * FROM Areas WHERE district IN ('Dhaka', 'Chattogram', 'Rajshahi');

-- 16. LIKE: districts starting with 'Dhaka' and customer names starting with 'R'
SELECT * FROM Areas WHERE district LIKE 'Dhaka%';
SELECT * FROM Customers WHERE customer_name LIKE 'R%';

-- 17. IS NULL: outages whose restoration time is not yet recorded
SELECT * FROM Outages WHERE restoration_time IS NULL;

-- 18. ORDER BY: highest bill first
SELECT * FROM Electricity_Bills ORDER BY bill_amount DESC;

-- 19. GROUP BY: number of outages per area
SELECT area_id, COUNT(*) AS total_outage FROM Outages GROUP BY area_id;

-- 20. HAVING: areas with more than 1 outage (real condition is > 10; demo data is small)
SELECT area_id, COUNT(*) AS total_outage
FROM Outages
GROUP BY area_id
HAVING COUNT(*) > 1;


-- 21. COUNT(): total customers and total outages
SELECT COUNT(*) AS total_customers FROM Customers;
SELECT COUNT(*) AS total_outages FROM Outages;

-- 22. SUM(): total bill amount
SELECT SUM(bill_amount) AS total_bill FROM Electricity_Bills;

-- 23. AVG(): average bill and average outage duration
SELECT AVG(bill_amount) AS avg_bill FROM Electricity_Bills;
SELECT AVG(duration_min) AS avg_outage_min FROM Outages;

-- 24. MIN(): lowest bill and shortest outage
SELECT MIN(bill_amount) AS min_bill FROM Electricity_Bills;
SELECT MIN(duration_min) AS min_outage_min FROM Outages;

-- 25. MAX(): highest bill and longest outage
SELECT MAX(bill_amount) AS max_bill FROM Electricity_Bills;
SELECT MAX(duration_min) AS max_outage_min FROM Outages;


-- 26. INNER JOIN: customer name with bill
SELECT customer_name, bill_month, bill_amount
FROM Customers
INNER JOIN Electricity_Bills ON Customers.customer_id = Electricity_Bills.customer_id;

-- 27. LEFT JOIN: all customers, including those with no bill
SELECT customer_name, bill_month, bill_amount
FROM Customers
LEFT JOIN Electricity_Bills ON Customers.customer_id = Electricity_Bills.customer_id;

-- 28. RIGHT JOIN: all bill records with matching customer
SELECT customer_name, bill_id, bill_amount
FROM Customers
RIGHT JOIN Electricity_Bills ON Customers.customer_id = Electricity_Bills.customer_id;

-- 29. FULL OUTER JOIN: all customer and bill data together
SELECT customer_name, bill_id, bill_amount
FROM Customers
FULL OUTER JOIN Electricity_Bills ON Customers.customer_id = Electricity_Bills.customer_id;

-- 30. SELF JOIN: compare bills of customers from the same area in the same month
SELECT c1.customer_name AS customer_1, b1.bill_amount AS bill_1,
       c2.customer_name AS customer_2, b2.bill_amount AS bill_2
FROM Customers c1
JOIN Customers c2 ON c1.area_id = c2.area_id AND c1.customer_id < c2.customer_id
JOIN Electricity_Bills b1 ON b1.customer_id = c1.customer_id
JOIN Electricity_Bills b2 ON b2.customer_id = c2.customer_id AND b2.bill_month = b1.bill_month;


-- 31. UPDATE: change a customer's address and a bill's status
UPDATE Customers SET address = 'House 12, Road 5, Mirpur-10, Dhaka' WHERE customer_id = 1;
UPDATE Electricity_Bills SET bill_status = 'Paid' WHERE bill_id = 3;
SELECT * FROM Electricity_Bills;

-- 32. DELETE: remove a duplicate outage report
INSERT INTO Outages VALUES (5, 1, 1, '2026-11-01T14:00:00', '2026-11-01T15:30:00', 90, 'Load-shedding');
DELETE FROM Outages WHERE outage_id = 5;
SELECT * FROM Outages;

-- 33. CASE WHEN: Bill Category (Low / Medium / High)
SELECT bill_id, bill_amount,
CASE
    WHEN bill_amount < 1000 THEN 'Low Bill'
    WHEN bill_amount <= 2500 THEN 'Medium Bill'
    ELSE 'High Bill'
END AS bill_category
FROM Electricity_Bills;

-- 34. SUBQUERY: customer with the highest electricity usage under Power Station 1
SELECT customer_name FROM Customers
WHERE customer_id = (
    SELECT TOP 1 b.customer_id
    FROM Electricity_Bills b, Customers c
    WHERE b.customer_id = c.customer_id AND c.station_id = 1
    ORDER BY b.units_used DESC
);

-- 35. UNION: customer lists of Power Station 1 and 3 combined
SELECT customer_name FROM Customers WHERE station_id = 1
UNION
SELECT customer_name FROM Customers WHERE station_id = 3;

-- 36. EXISTS: check whether a customer has a bill or complaint record
SELECT customer_name FROM Customers c
WHERE EXISTS (SELECT 1 FROM Electricity_Bills b WHERE b.customer_id = c.customer_id)
   OR EXISTS (SELECT 1 FROM Complaints cp WHERE cp.customer_id = c.customer_id);
GO


-- 37. CREATE VIEW: customer name, meter, area and monthly bill together
CREATE VIEW v_customer_bill AS
SELECT customer_name, meter_number, area_name, bill_month, bill_amount
FROM Customers, Areas, Electricity_Bills
WHERE Customers.area_id = Areas.area_id
AND Customers.customer_id = Electricity_Bills.customer_id;
GO
SELECT * FROM v_customer_bill;
GO


-- 38. CREATE INDEX: fast search by meter number and customer ID
CREATE UNIQUE INDEX idx_meter ON Customers(meter_number);
CREATE INDEX idx_bill_customer ON Electricity_Bills(customer_id);
GO


-- 39. TRIGGER: when a bill becomes 'Paid', automatically add a payment history record
CREATE TRIGGER trg_bill_paid
ON Electricity_Bills
AFTER UPDATE
AS
BEGIN
    INSERT INTO Bill_Payments
    SELECT (SELECT ISNULL(MAX(payment_id), 0) FROM Bill_Payments) + ROW_NUMBER() OVER (ORDER BY i.bill_id),
           i.bill_id, i.customer_id, CAST(GETDATE() AS DATE), i.bill_amount, 'Auto', 'Full Payment (Trigger)'
    FROM inserted i
    JOIN deleted d ON i.bill_id = d.bill_id
    WHERE i.bill_status = 'Paid' AND d.bill_status <> 'Paid';
END
GO

-- Trigger test: updating Bill 1 to Paid adds a new row in Bill_Payments
SELECT * FROM Bill_Payments;
UPDATE Electricity_Bills SET bill_status = 'Paid' WHERE bill_id = 1;
SELECT * FROM Bill_Payments;
GO


-- 40. STORED PROCEDURE: monthly bill and payment history by customer ID
CREATE PROCEDURE GetCustomerBillHistory @customer_id INT
AS
BEGIN
    SELECT customer_name, meter_number, bill_month, units_used, bill_amount, bill_status
    FROM Customers, Electricity_Bills
    WHERE Customers.customer_id = Electricity_Bills.customer_id
    AND Customers.customer_id = @customer_id;

    SELECT payment_id, bill_id, payment_date, amount_paid, payment_method, remarks
    FROM Bill_Payments
    WHERE customer_id = @customer_id;
END
GO

EXEC GetCustomerBillHistory 1;
GO