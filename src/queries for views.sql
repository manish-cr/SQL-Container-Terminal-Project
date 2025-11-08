-- Assign available berth to the scheduled ship
INSERT INTO datetime(datetime) VALUES
('2024-04-20 08:00:00'),  -- arrival 
('2024-04-22 18:00:00');    -- departure 

INSERT INTO ship_schedule (berth_id, mmsi, arrival, departure) 
VALUES 
    (
        COALESCE(
            (SELECT berth_id 
            FROM ship_schedule 
            WHERE departure < '2024-04-20 08:00:00' 
            ORDER BY departure DESC 
            LIMIT 1),
            (SELECT berth_id FROM berths LIMIT 1) -- If no earlier departing berth is available, choose the first available berth
        ),
        (SELECT mmsi FROM ships LIMIT 1),  -- Assuming only one ship exists in the `ships` table
        '2024-04-20 08:00:00',
        '2024-04-22 18:00:00'
    );

-- View for Location Availability
CREATE VIEW LocationAvailability AS
SELECT yl.bay, yl.row, yl.tier, 
       CASE 
         WHEN lm.ISO_id IS NULL THEN 'Available' 
         ELSE 'Occupied' 
       END as status
FROM yard_location yl
LEFT JOIN load_movement lm ON yl.bay = lm.yard_bay 
                            AND yl.row = lm.yard_row 
                            AND yl.tier = lm.yard_tier
                            AND lm.end_time > CURRENT_TIMESTAMP;

-- View for ContainerStatus
CREATE VIEW ContainerStatus AS
SELECT c.ISOCode, 
       CASE 
         WHEN lm.end_time > CURRENT_TIMESTAMP THEN 'In Terminal' 
         ELSE 'Not in Terminal' 
       END as status
FROM containers c
LEFT JOIN load_movement lm ON c.ISOCode = lm.ISO_id;

-- Report of daily ship movements
SELECT s.name, s.flag, ss.arrival, ss.departure
FROM ships s
JOIN ship_schedule ss ON s.mmsi = ss.mmsi
WHERE DATE(ss.arrival) = '2024-04-10' OR DATE(ss.departure) = '2024-04-10';

-- Report of daily container movements
SELECT c.ISOCode, lm.start_time, lm.end_time
FROM containers c
JOIN load_movement lm ON c.ISOCode = lm.ISO_id
WHERE DATE(lm.start_time) = '2024-04-10' OR DATE(lm.end_time) = '2024-04-10';

-- overlapping time schedule
SELECT 
    ss1.mmsi AS conflicting_mmsi_1,
    ss2.mmsi AS conflicting_mmsi_2,
    ss1.arrival AS conflicting_arrival_1,
    ss1.departure AS conflicting_departure_1,
    ss2.arrival AS conflicting_arrival_2,
    ss2.departure AS conflicting_departure_2
FROM 
    ship_schedule ss1
JOIN 
    ship_schedule ss2 ON ss1.mmsi <> ss2.mmsi
WHERE 
    (ss1.arrival, ss1.departure) OVERLAPS (ss2.arrival, ss2.departure);

-- vessel should be at berth when a container is loaded
SELECT 
    lm.mmsi,
    lm.start_time AS load_start_time,
    ss.arrival AS berth_arrival,
    ss.departure AS berth_departure
FROM 
    load_movement lm
JOIN 
    ship_schedule ss ON lm.mmsi = ss.mmsi AND lm.start_time BETWEEN ss.arrival AND ss.departure;

-- the location to which a container is unloaded should be available
SELECT 
    um.mmsi,
    um.start_time AS unload_start_time,
    um.yard_bay AS unload_bay,
    um.yard_row AS unload_row,
    um.yard_tier AS unload_tier
FROM 
    unload_movement um
LEFT JOIN 
    yard_location yl ON um.yard_bay = yl.bay AND um.yard_row = yl.row AND um.yard_tier = yl.tier
WHERE 
    yl.bay IS NULL;