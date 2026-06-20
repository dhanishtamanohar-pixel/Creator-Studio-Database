# Creator Studio & Podcast Management Database

## Project Overview
This repository contains the technical implementation of a relational database designed to manage digital content creators, podcast episodes, content categories, and corporate sponsorships. It was developed as the primary task for the B103 Databases & Big Data module.

## System Architecture
The database (`CreatorStudioDB`) is normalized to the 3rd Normal Form (3NF) and consists of five interconnected entities:
* **ContentCategories:** Defines the genre and target audience of the content.
* **Creators:** Manages the hosts and producers creating the episodes.
* **Sponsors:** Tracks corporate brands purchasing ad spots.
* **Episodes:** The core operational table linking content to creators and categories.
* **AdPlacements:** A many-to-many junction table handling financial transactions, connecting episodes to sponsors, and tracking ad positions (e.g., Pre-Roll, Mid-Roll).

## Repository Contents
* `1_Schema_Setup.sql`: Contains the DDL statements for database creation, table structures, Primary/Foreign keys, and data validation constraints.
* `2_Data_Population.sql`: Contains DML statements to populate the database with realistic, context-specific sample data.
* `3_System_Queries.sql`: Contains the business logic queries demonstrating CRUD operations, advanced JOINs, and mathematical aggregations (e.g., calculating total ad revenue per creator).
* `Master_Database_Dump.sql`: A complete, self-contained export of the database structure and data (if generated).

## Technology Stack
* **Engine:** MySQL Community Server
* **Language:** SQL (DDL, DML, DQL)

## How to Run
1. Execute `1_Schema_Setup.sql` in a MySQL environment to build the architecture.
2. Execute `2_Data_Population.sql` to insert the structured data.
3. Execute `3_System_Queries.sql` individually to test the system operations and business logic.
