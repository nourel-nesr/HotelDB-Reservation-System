# Hotel Reservation Management System (`HotelDB`)

Relational SQL Server database project for managing hotel rooms, room types, guests, contact details, reservations, staff, and extra services.

## Database Schema
* **Rooms & Types:** `ROOM_TYPE`, `ROOM`
* **Guests & Contacts:** `GUEST`, `GUEST_PHONE`, `GUEST_EMAIL`
* **Reservations & Staff:** `RESERVATION`, `STAFF`, `STAFF_PHONE`
* **Services & Usage:** `SERVICE`, `SERVICE_USAGE`

## Project Files
* `schema/01_create_tables.sql` — Creates `HotelDB` and all 10 tables with primary keys, foreign keys, unique constraints, and check constraints
* `data/02_insert_data.sql` — Inserts sample records across all tables
* `queries/03_queries.sql` — Contains `ORDER BY`, `WHERE`, `LIKE`, `JOIN` (`LEFT`, `INNER`, `FULL OUTER`, `RIGHT`), and aggregate (`AVG`, `COUNT`, `MIN`, `MAX`, `SUM`) queries

## How to Run in SSMS
1. Open **SQL Server Management Studio (SSMS)** and connect to your SQL Server instance.
2. Open and execute `schema/01_create_tables.sql`.
3. Open and execute `data/02_insert_data.sql`.
4. Open and execute queries in `queries/03_queries.sql` against `HotelDB`.

## Diagrams
* **Entity-Relationship Diagram (ERD):**
  ![ERD](diagrams/ERD.jpeg)
* **Relational Mapping Schema:**
  ![Mapping Schema](diagrams/mapping_schema.jpeg)