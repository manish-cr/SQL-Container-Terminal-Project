# Container Terminal Management System
Overview  
A database application designed to manage container operations at the terminal. This system tracks ship movements, berth assignments, and container operations including loading, unloading, and transfers within the terminal yard.  

Business Context  
The system serves as the operational backbone for managing maritime container logistics, providing real-time visibility into ship schedules, berth utilization, and container movements while maintaining comprehensive historical data for analysis and reporting.  

Core Entities & Data Model
Primary Entities
**Ships**  
- MMSI (Maritime Mobile Service Identity) - Primary Key
- Name (e.g., PACIFIC NINGBO)
- Flag (e.g., Singapore)
- Length (in meters)
- Width (in meters)

Additional operational attributes

**Containers**  
ISO Code (ISO 6346 identification) - Primary Key (e.g., MSCU5285725)

Additional container specifications and status information

**Berths**  
Berth ID (Natural number) - Primary Key

Operational characteristics and capabilities

**Yard Locations**  
- Bay (Natural number)
- Row (Natural number)
- Tier (Natural number)
Composite primary key: (Bay, Row, Tier)

Note: Single yard for entire terminal

Operational Tracking
Ship Operations
Actual and expected arrival/departure times

Berth assignments and changes

Historical schedule conservation

Container Movements
Loading: Yard location → Ship at berth

Unloading: Ship at berth → Yard location

Transfers: Between locations within yard

Complete timestamp tracking (start/end times)

Historical movement conservation

Key Features
Real-time Tracking
Live status of containers and ships

Current berth assignments

Active container movements

Historical Data Conservation
Complete audit trail of ship schedules

Historical container movement records

Operational performance data

Operational Management
Berth utilization monitoring

Yard location management

Container flow optimization

Technical Specifications
Database Constraints
Natural primary keys (no surrogate IDs)

Comprehensive foreign key relationships

Nullity constraints enforcing data integrity

Temporal constraints for operation timelines

Data Integrity
All operations have known start/end timestamps

Expected times can be updated as needed

Historical records are immutable once completed

Project Structure
```text
.
├── assets
│   └── ERD-withAggregation.jpg
├── README.md
├── specifications.md
└── src
    ├── create.sql
    ├── queries for views.sql
    └── test_insert.sql
```