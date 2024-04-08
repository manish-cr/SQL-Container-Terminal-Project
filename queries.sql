-- q4: Assign available berth to the scheduled ship
INSERT INTO datetime(datetime) VALUES
('2024-04-20 08:00:00'),  -- arrival 
('2024-04-22 18:00:00');    -- departure 

INSERT INTO ship_schedule (berth_id, mmsi, arrival, departure) 
VALUES (1, '123456789', '2024-04-20 08:00:00', '2024-04-22 18:00:00');

UPDATE ship_schedule 
SET berth_id = (
    SELECT berth_id 
    FROM berths 
    WHERE berth_id NOT IN (
        SELECT berth_id 
        FROM ship_schedule 
        WHERE arrival <= '2024-04-22 18:00:00' 
        AND departure >= '2024-04-20 08:00:00'
    )
    LIMIT 1
)
WHERE mmsi = '123456789';

-- q4: 

