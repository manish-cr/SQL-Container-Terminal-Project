## Specifications of the DB
A company has been commissioned to design and implement a database application
to manage the container operations at the Persinggahan terminal. The application tracks ships arriving at the
different berths and containers being loaded, unloaded, and transferred in the terminal's yard.
The application stores the containers' ISO standard (ISO 6346) identification (e.g., MSCU5285725), and
other information left to your design decision. It stores the ships' Maritime Mobile Service Identity (MMSI)
number (e.g., 563159100), name (e.g., PACIFIC NINGBO), flag (e.g. Singapore), dimensions (e.g., her length
is 129.57 meters and her width is 20.83 meters). It stores the
berths' identifier (a natural number). The application stores
the locations in the yard. The terminal has a single yard. A location in the yard is identified by its bay, row,
and tier numbers (natural numbers identifying the bay, the row, and the tier.)

The application tracks the real-time and expected status of containers and ships. It tracks the ships' actual
and expected arrival and departure times and assigns berths. It tracks container movements in the yard,
including loading from a location to a ship at berth, unloading from a ship at berth to a location, and transfers
between locations within the yard. We assume that the past, current, and expected arrival, departure, start
and end dates and times of each operation are always known (although the expected date and times can be
updated, if necessary). The application conserves historical data about ships' schedules (arrival and departure
dates and times) and containers' movements (start and end dates and times) but does not track updates on
these dates and times  

The steps we take to solve this is to:  
1. Create a data model (ERD found in the `assets` folder)
2. Write the SQL commands to create the data with appropriate primary/foreign key constraints and nullity constraints
3. Insert mock data for testing purposes