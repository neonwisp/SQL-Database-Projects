-- ITD 256 Advanced Database Management | Hands-On Exercise #4
-- Scenario 1: Veterinary Microchip Records | MySQL 8.0+
-- Student: Ashlee Raya | Section: 256 #E80W | Date: December 13, 2026

CREATE DATABASE IF NOT EXISTS VeterinaryMicrochipDB;
USE VeterinaryMicrochipDB;

-- Drop child table before parent table so the script can be rerun.
DROP TABLE IF EXISTS Pet;
DROP TABLE IF EXISTS Owner;

CREATE TABLE Owner (
    OwnerID VARCHAR(10) NOT NULL,
    OwnerName VARCHAR(100) NOT NULL,
    OwnerPhone VARCHAR(20) NOT NULL,
    OwnerEmail VARCHAR(255) NOT NULL,
    CONSTRAINT pk_owner PRIMARY KEY (OwnerID),
    CONSTRAINT uq_owner_email UNIQUE (OwnerEmail)
) ENGINE=InnoDB;

CREATE TABLE Pet (
    MicroChipID VARCHAR(10) NOT NULL,
    PetName VARCHAR(100) NOT NULL,
    PetType VARCHAR(30) NOT NULL,
    Gender VARCHAR(10) NOT NULL,
    OwnerID VARCHAR(10) NOT NULL,
    CONSTRAINT pk_pet PRIMARY KEY (MicroChipID),
    CONSTRAINT chk_pet_type CHECK (PetType IN ('Dog', 'Cat')),
    CONSTRAINT chk_pet_gender CHECK (Gender IN ('Boy', 'Girl')),
    CONSTRAINT fk_pet_owner FOREIGN KEY (OwnerID)
        REFERENCES Owner (OwnerID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

INSERT INTO Owner (OwnerID, OwnerName, OwnerPhone, OwnerEmail) VALUES
('OID100', 'Jennifer', '(555)123-1234', 'jennifer@example.com'),
('OID101', 'Andrea',   '(555)123-1235', 'andrea@example.com'),
('OID102', 'Andy',     '(555)123-1236', 'andy@example.com'),
('OID103', 'Sharon',   '(555)123-1237', 'sharon@example.com'),
('OID104', 'Juan',     '(555)123-1238', 'juan@example.com'),
('OID105', 'Jessica',  '(555)123-1239', 'Jessica@example.com'),
('OID106', 'Ralph',    '(555)123-1230', 'ralph@example.com'),
('OID107', 'Freddy',   '(555)123-0234', 'freddy@example.com'),
('OID108', 'Betty',    '(555)123-2234', 'betty@example.com');

INSERT INTO Pet (MicroChipID, PetName, PetType, Gender, OwnerID) VALUES
('A12345', 'Oscar',   'Dog', 'Boy',  'OID100'),
('A12367', 'Bella',   'Cat', 'Girl', 'OID101'),
('A12369', 'Bear',    'Cat', 'Boy',  'OID102'),
('A12350', 'Buddy',   'Dog', 'Boy',  'OID103'),
('A12335', 'Coco',    'Dog', 'Girl', 'OID104'),
('A12372', 'Storm',   'Cat', 'Girl', 'OID105'),
('A12383', 'Nugget',  'Dog', 'Girl', 'OID106'),
('A12398', 'Cricket', 'Cat', 'Boy',  'OID107'),
('A11999', 'Snoopy',  'Dog', 'Boy',  'OID108');

-- Verification: each table should contain 9 records.
SELECT * FROM Owner ORDER BY OwnerID;
SELECT * FROM Pet ORDER BY MicroChipID;

-- Verify the one-to-many relationship with an INNER JOIN.
SELECT
    Pet.MicroChipID, Pet.PetName, Pet.PetType, Pet.Gender,
    Owner.OwnerID, Owner.OwnerName, Owner.OwnerPhone, Owner.OwnerEmail
FROM Pet
INNER JOIN Owner ON Pet.OwnerID = Owner.OwnerID
ORDER BY Pet.MicroChipID;

SELECT
    (SELECT COUNT(*) FROM Owner) AS OwnerCount,
    (SELECT COUNT(*) FROM Pet) AS PetCount;
