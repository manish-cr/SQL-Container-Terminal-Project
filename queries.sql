-- q4: Assign available berth to the scheduled ship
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


--q5: overlapping time schedule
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


--q5: vessel should be at berth when a container is loaded
SELECT 
    lm.mmsi,
    lm.start_time AS load_start_time,
    ss.arrival AS berth_arrival,
    ss.departure AS berth_departure
FROM 
    load_movement lm
JOIN 
    ship_schedule ss ON lm.mmsi = ss.mmsi AND lm.start_time BETWEEN ss.arrival AND ss.departure;

--q5: the location to which a container is unloaded should be available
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


