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



-- q4: 

