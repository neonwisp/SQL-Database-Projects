# ITD 256 – Database Projects

This repository contains database coursework completed for **ITD 256: Advanced Database Management** at Northern Virginia Community College.

## Project: Veterinary Microchip Database

**Exercise:** Hands-On Exercise #4  
**Scenario:** Scenario 1 – Veterinary Microchip Records  
**Database application:** MySQL / MySQL Workbench

### Project overview

The Veterinary Microchip Database organizes pet microchip information and owner contact information into two related tables. It follows the normalized design developed for the previous exercise.

### Database structure

| Table | Primary key | Attributes |
|---|---|---|
| `Owner` | `OwnerID` | `OwnerName`, `OwnerPhone`, `OwnerEmail` |
| `Pet` | `MicroChipID` | `PetName`, `PetType`, `Gender`, `OwnerID` |

### Relationship

`Owner` and `Pet` have a **one-to-many** relationship:

- `Owner.OwnerID` is the primary key in the `Owner` table.
- `Pet.MicroChipID` is the primary key in the `Pet` table.
- `Pet.OwnerID` is a foreign key referencing `Owner.OwnerID`.

One owner can be associated with multiple pets. Each pet record references an owner.

### SQL concepts used

- `CREATE DATABASE` and `CREATE TABLE`
- Primary key and foreign key constraints
- `NOT NULL` and `UNIQUE` constraints
- `CHECK` constraints for pet type and gender
- `INSERT INTO` statements to populate the tables
- `SELECT` statements to verify the records
- `INNER JOIN` to display pets with their owner information

### Data and verification

The tables are populated with the nine owner records and nine pet records provided in Scenario 1. Verification queries are included in the SQL script to display both tables, join the related records, and count the rows.

Expected counts:

| Table / query | Expected rows |
|---|---:|
| `Owner` | 9 |
| `Pet` | 9 |
| `INNER JOIN` result | 9 |

### Files

- `HOExercise4_Raya.sql` – SQL script to create the database and tables, apply constraints, insert the scenario data, and run verification queries.
- `HOExercise4_Raya.docx` – written assignment summary.

### How to run

1. Open MySQL Workbench and connect to a MySQL Server.
2. Open `HOExercise4_Raya.sql`.
3. Execute the script.
4. Refresh the Schemas panel and expand `VeterinaryMicrochipDB`.
5. Check the `Owner` and `Pet` tables.
6. Run the verification queries at the end of the script.

**Note:** The script drops and recreates the `Pet` and `Owner` tables before inserting the scenario data. Running it again resets those two tables to the supplied scenario records. Do not run it in a database containing data you need to keep.

---

This project was completed as part of an academic database management exercise. The scenario data is sample data supplied for the assignment.
