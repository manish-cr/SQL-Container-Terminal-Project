CREATE TABLE berths ( 
    berth_id INTEGER PRIMARY KEY
); 

CREATE TABLE ships( 
    name VARCHAR(255) NOT NULL, 
    flag VARCHAR (60) NOT NULL, 
    length FLOAT NOT NULL, 
    width FLOAT NOT NULL, 
    mmsi INTEGER PRIMARY KEY
); 

CREATE TABLE datetime( 
    datetime TIMESTAMP PRIMARY KEY
); 

CREATE TABLE ship_schedule ( 
    berth_id INTEGER, 
    mmsi INTEGER, 
    arrival TIMESTAMP, 
    departure TIMESTAMP NOT NULL, 
    PRIMARY KEY (berth_id, mmsi, arrival), 
    FOREIGN KEY (berth_id) REFERENCES berths(berth_id), 
    FOREIGN KEY(mmsi) REFERENCES ships(mmsi), 
    FOREIGN KEY (arrival) REFERENCES datetime(datetime), 
    FOREIGN KEY (departure) REFERENCES datetime(datetime)
); 

CREATE TABLE containers( 
    ISOCode VARCHAR(255) PRIMARY KEY,
    type VARCHAR(255) NOT NULL
); 

CREATE TABLE yard_location( 
    bay INTEGER, 
    row INTEGER, 
    tier INTEGER, 
    PRIMARY KEY (bay, row, tier)
); 

CREATE TABLE load_movement( 
    berth_id INTEGER NOT NULL, 
    mmsi INTEGER, 
    start_time TIMESTAMP,  
    end_time TIMESTAMP NOT NULL, 
    ISO_id VARCHAR(255), 
    yard_bay INTEGER NOT NULL,  
    yard_row INTEGER NOT NULL,  
    yard_tier INTEGER NOT NULL, 
    PRIMARY KEY (ISO_id, start_time, mmsi),  
    FOREIGN KEY (berth_id) REFERENCES berths(berth_id),  
    FOREIGN KEY(mmsi) REFERENCES ships(mmsi),  
    FOREIGN KEY (start_time) REFERENCES datetime(datetime),  
    FOREIGN KEY (end_time) REFERENCES datetime(datetime), 
    FOREIGN KEY (ISO_id) REFERENCES containers(ISOCode), 
    FOREIGN KEY (yard_bay, yard_row, yard_tier) REFERENCES yard_location(bay, row, tier)
); 

CREATE TABLE unload_movement( 
    start_time TIMESTAMP, 
    end_time TIMESTAMP NOT NULL,  
    ISO_id VARCHAR(255), 
    berth_id INTEGER NOT NULL, 
    mmsi INTEGER, 
    yard_bay INTEGER NOT NULL, 
    yard_row INTEGER NOT NULL, 
    yard_tier INTEGER NOT NULL, 
    PRIMARY KEY(ISO_id, start_time, yard_bay, yard_row, yard_tier), 
    FOREIGN KEY (berth_id) REFERENCES berths(berth_id),  
    FOREIGN KEY(mmsi) REFERENCES ships(mmsi),  
    FOREIGN KEY (start_time) REFERENCES datetime(datetime),  
    FOREIGN KEY (end_time) REFERENCES datetime(datetime), 
    FOREIGN KEY(ISO_id) REFERENCES containers(ISOCode), 
    FOREIGN KEY (yard_bay, yard_row, yard_tier) REFERENCES yard_location(bay, row, tier) 
); 

CREATE TABLE transfer_movement( 
    start_time TIMESTAMP, 
    end_time TIMESTAMP NOT NULL,  
    ISO_id VARCHAR(255), 
    yard_bay INTEGER NOT NULL, 
    yard_row INTEGER NOT NULL, 
    yard_tier INTEGER NOT NULL, 
    PRIMARY KEY (ISO_id, start_time, yard_bay, yard_row, yard_tier), 
    FOREIGN KEY (start_time) REFERENCES datetime(datetime),  
    FOREIGN KEY (end_time) REFERENCES datetime(datetime), 
    FOREIGN KEY(ISO_id) REFERENCES containers(ISOCode), 
    FOREIGN KEY (yard_bay, yard_row, yard_tier) REFERENCES yard_location(bay, row, tier) 
); 
