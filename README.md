# Colby Access

**Colby College - CS330: Real-World Database Design, Development, and Deployment**  

## Project Overview

Colby Access is a database project designed to organize accessibility and inclusivity information about buildings on Colby College's campus. Inspired by accessibility guides such as AccessAble, the database is intended to support a website where prospective students, families, and other visitors can look up building-specific information before navigating campus.

The project focuses on information such as nearby parking, accessible parking spaces, entrances, restrooms, elevators, and amenities. The database is designed to support an initial selection of campus buildings and potential expansion to additional locations.

## Repository Files

| File | Description |
| --- | --- |
| `create-colbyaccess.sql` | Creates the `colby_access` MySQL database and selects it. |
| `create-colbyaccess-schema-tables.sql` | Creates the nine database tables, including their primary and foreign key constraints. |
| `example-query.sql` | Contains basic `SELECT` statements and an example join query for retrieving parking information for buildings whose names contain `museum`. |

## Database Structure

The schema contains nine tables:

- **`building`** — Building names, locations, public access status, descriptions, and addresses.
- **`parking_lot`** — Parking lot locations, permit types, accessible-space counts, and notes.
- **`building_parking_lot`** — Connects buildings to parking lots, including distance and path notes. Its composite primary key is (`building_id`, `parking_lot_id`).
- **`restroom`** — Restroom locations, gender designations, occupancy, and accessibility attributes.
- **`entrance`** — Entrance locations, door widths, entry systems, ramps, steps, and notes.
- **`amenity`** — Building amenities, their floor locations, descriptions, and accessibility information.
- **`elevator`** — Elevator locations and accessibility-related features.
- **`elevator_floor`** — Records the floors served by each elevator.
- **`media_asset`** — Stores Google Drive file identifiers, alt text, captions, and optional references to buildings or facilities.

The schema uses foreign keys to connect facilities to buildings. `media_asset` has nullable foreign keys for several feature types, allowing an asset record to reference the relevant building or facility.

## Setup

**Requirements:** MySQL Server and a MySQL client, such as MySQL Workbench.

1. Clone or download this repository.
2. Connect to your MySQL server.
3. Run `create-colbyaccess.sql` to create and select the database.
4. Run `create-colbyaccess-schema-tables.sql` to create the tables.
5. Once data has been added, run the statements in `example-query.sql` to inspect records and test a sample join.

From a terminal with the MySQL client installed, the first two scripts can also be run in order:

```bash
mysql -u YOUR_USERNAME -p < create-colbyaccess.sql
mysql -u YOUR_USERNAME -p < create-colbyaccess-schema-tables.sql
```

**Note:** The supplied SQL scripts create the database and tables but do not insert sample data. Queries will return no rows until records are populated.

## Example Query

`example-query.sql` includes a query intended to retrieve parking lot details for a building matching the search term `museum`. It joins `parking_lot`, `building_parking_lot`, and `building` to return parking availability and path information.

**Known issue:** The example query references `building_parking_lot.distance_in_ft`, while the table definition uses `distance_in_miles`. These column names must be made consistent before that query will execute successfully.

## Project Scope

The database is intended as the backend for a campus accessibility guide. Future development could include a web interface, additional campus buildings, more detailed facility information, and testing with prospective users. The current repository contains the SQL schema and an example query, not a complete web application.
