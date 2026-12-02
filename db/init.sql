-- Canadian Vehicle Registry
-- Run once on a fresh database. Running the sample inserts again will repeat primary keys.
CREATE DATABASE IF NOT EXISTS Canadian_vehicle_registry;
USE Canadian_vehicle_registry;

-- Create the provinces table and add three Canadian provinces.
CREATE TABLE IF NOT EXISTS Provinces(
ProvinceID INT AUTO_INCREMENT PRIMARY KEY,
ProvinceName VARCHAR(50) NOT NULL,
RegionCode CHAR(2) NOT NULL
);

INSERT INTO Provinces (ProvinceID,ProvinceName,RegionCode) VALUES
(1,'Ontario','ON'),
(2,'Quebec','QC'),
(3,'British Columbia','BC');

-- Create the vehicles table. Each vehicle belongs to one province.
CREATE TABLE IF NOT EXISTS Vehicles(
VIN CHAR(17) PRIMARY KEY,
Make VARCHAR(50) NOT NULL,
Model VARCHAR(50) NOT NULL,
Year INT NOT NULL,
Color VARCHAR(50) NOT NULL,
ProvinceID INT NOT NULL,
Status VARCHAR(50) NOT NULL,
FOREIGN KEY(ProvinceID) REFERENCES Provinces(ProvinceID)
);

INSERT INTO Vehicles(VIN,Make,Model,Year,Color,ProvinceID,Status) VALUES
('KM8KN4AE7PU284631','Hyundai','IONIQ 5',2023,'White',1,'Stolen'),
('3CZRZ2H58PM716492','Honda','HR-V',2023,'Black',2,'Stolen'),
('JA4AJ3AU6CZ508317','Mitsubishi','RVR',2012,'Silver',1,'Active'),
('WBA3B3C59DF862745','BMW','328i',2013,'Grey',1,'Active'),
('2T3R1RFV4NC395182','Toyota','RAV4',2022,'Blue',3,'Stolen'),
('1FTEW1EP8LFA73196','Ford','F-150',2020,'Red',2,'Stolen'),
('2HKRW2H89MH614273','Honda','CR-V',2021,'Grey',1,'Stolen'),
('JM3KFBCM5P0478261','Mazda','CX-5',2023,'Black',3,'Recovered');

-- Create the owners table and add five sample owners.
CREATE TABLE IF NOT EXISTS Owners(
OwnerID INT AUTO_INCREMENT PRIMARY KEY,
FullName VARCHAR(50) NOT NULL,
Address VARCHAR(100) NOT NULL,
PhoneNumber VARCHAR(20) NOT NULL,
DriverLicense VARCHAR(50) NOT NULL
);

INSERT INTO Owners(FullName,Address,PhoneNumber,DriverLicense) VALUES
('Malcolm Trude','14 Frank Street, Kingston, ON','613-987-6767','MENT-ON-001'),
('Tony Stark','28 Queen Street, Montreal, QC','514-329-9134','NOND-QC-002'),
('Harry Potter','194 Hogwarts Drive, Vancouver, BC','604-555-0103','LONS-BC-003'),
('Loki Odinson','42 Asgard Road, Ottawa, ON','613-555-3967','BRIN-ON-004'),
('Tyler Durden','56 Boxing Street, Victoria, BC','250-555-0105','HERO-BC-005');

-- Track which owner registered each vehicle and when.
CREATE TABLE IF NOT EXISTS Vehicles_Registrations(
RegistrationID INT AUTO_INCREMENT PRIMARY KEY,
VIN CHAR(17) NOT NULL,
OwnerID INT NOT NULL,
RegistrationStart DATE NOT NULL,
RegistrationEnd DATE NOT NULL,
FOREIGN KEY(VIN) REFERENCES Vehicles(VIN),
FOREIGN KEY(OwnerID) REFERENCES Owners(OwnerID)
);

INSERT INTO Vehicles_Registrations(VIN,OwnerID,RegistrationStart,RegistrationEnd) VALUES
('KM8KN4AE7PU284631',1,'2025-06-12','2027-06-11'),
('3CZRZ2H58PM716492',2,'2026-08-21','2027-08-20'),
('JA4AJ3AU6CZ508317',4,'2025-04-15','2027-04-14'),
('WBA3B3C59DF862745',4,'2024-09-10','2026-09-09'),
('WBA3B3C59DF862745',1,'2026-09-10','2028-09-09'),
('2T3R1RFV4NC395182',3,'2026-11-03','2027-11-02'),
('1FTEW1EP8LFA73196',2,'2026-05-18','2027-05-17'),
('2HKRW2H89MH614273',4,'2025-07-22','2027-07-21'),
('JM3KFBCM5P0478261',5,'2026-10-05','2027-10-04');

-- Store theft reports. RecoveryDate is NULL while a vehicle is missing.
CREATE TABLE IF NOT EXISTS Theft_Reports(
ReportID INT AUTO_INCREMENT PRIMARY KEY,
VIN CHAR(17) NOT NULL,
DateReported DATE NOT NULL,
ReportingAgency VARCHAR(100) NOT NULL,
IncidentStatus VARCHAR(20) NOT NULL,
RecoveryDate DATE,
FOREIGN KEY(VIN) REFERENCES Vehicles(VIN)
);

INSERT INTO Theft_Reports(VIN,DateReported,ReportingAgency,IncidentStatus,RecoveryDate) VALUES
('KM8KN4AE7PU284631','2026-09-14','Kingston Police','Open',NULL),
('3CZRZ2H58PM716492','2026-10-02','Montreal Police','Open',NULL),
('2T3R1RFV4NC395182','2026-11-12','Vancouver Police','Open',NULL),
('1FTEW1EP8LFA73196','2026-11-04','Montreal Police','Open',NULL),
('2HKRW2H89MH614273','2026-11-16','Ottawa Police','Open',NULL),
('JM3KFBCM5P0478261','2026-10-20','Victoria Police','Recovered','2026-10-24');

-- 1. Provincial Audit
-- Show Ontario vehicles and their registered owners on December 1, 2026.
SELECT Vehicles.VIN,Vehicles.Make,Vehicles.Model,Owners.FullName AS OwnerName
FROM Vehicles
JOIN Provinces ON Vehicles.ProvinceID=Provinces.ProvinceID
JOIN Vehicles_Registrations ON Vehicles.VIN=Vehicles_Registrations.VIN
JOIN Owners ON Vehicles_Registrations.OwnerID=Owners.OwnerID
WHERE Provinces.ProvinceName='Ontario'
AND Vehicles_Registrations.RegistrationStart<='2026-12-01'
AND Vehicles_Registrations.RegistrationEnd>='2026-12-01';

-- 2. National Hotlist Search
SELECT Vehicles.VIN,Vehicles.Make,Vehicles.Model,Provinces.ProvinceName,Theft_Reports.DateReported
FROM Vehicles
JOIN Provinces ON Vehicles.ProvinceID=Provinces.ProvinceID
LEFT JOIN Theft_Reports ON Vehicles.VIN=Theft_Reports.VIN
AND Theft_Reports.IncidentStatus='Open'
WHERE Vehicles.Status='Stolen';

-- 3. Theft Analytics
-- Count currently stolen vehicles by make, with the highest count first.
SELECT Make,COUNT(*) AS StolenCount
FROM Vehicles
WHERE Status='Stolen'
GROUP BY Make
ORDER BY StolenCount DESC,Make ASC;

-- 4. Record Update
-- Update Malcolm Trude's address using his unique owner ID.
SET SQL_SAFE_UPDATES=0;

UPDATE Owners
SET Address='225 Holden Street'
WHERE OwnerID=1;

SET SQL_SAFE_UPDATES=1;

SELECT OwnerID,FullName,Address
FROM Owners
WHERE OwnerID=1;

-- 5. Incident Intake
-- Log the Mitsubishi theft and change its vehicle status to Stolen.
INSERT INTO Theft_Reports(VIN,DateReported,ReportingAgency,IncidentStatus,RecoveryDate) VALUES
('JA4AJ3AU6CZ508317','2026-11-28','Toronto Police','Open',NULL);

SET SQL_SAFE_UPDATES=0;

UPDATE Vehicles
SET Status='Stolen'
WHERE VIN='JA4AJ3AU6CZ508317';

SET SQL_SAFE_UPDATES=1;


-- Optional cleanup. Running this command deletes the entire database.
-- DROP DATABASE Canadian_vehicle_registry;
