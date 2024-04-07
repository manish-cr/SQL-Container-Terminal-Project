-- Inserting Ships data
INSERT INTO Ships (mmsi, Name, Flag, Length, Width) VALUES
('123456789', 'Evergreen', 'TW', 400, 59),
('234567890', 'Maersk', 'DK', 300, 48);

-- Inserting Berths data
INSERT INTO Berths (berth_id) VALUES
(1),
(2);

-- Inserting datetime data (consists of timestamps of the different ship schedules, load_movements, unload_movements and transfer_movements of containers)
INSERT INTO datetime(datetime) VALUES
('2024-04-10 08:00:00'),
('2024-04-12 18:00:00'),
('2024-04-15 07:00:00'), 
('2024-04-17 20:00:00'),
('2024-04-10 08:01:00'), 
('2024-04-12 17:59:00'),
('2024-04-15 07:01:00'),
('2024-04-17 19:59:00'),
('2024-04-12 18:10:00'), 
('2024-04-12 18:20:00'),
('2024-04-17 20:10:00'),
('2024-04-17 20:20:00'),
('2024-04-12 18:21:00'),
('2024-04-12 18:30:00'),
('2024-04-17 20:21:00'),
('2024-04-17 20:30:00');

-- Inserting Containers data
INSERT INTO Containers (ISOCode, Type) VALUES
('MSCU1234567', 'Dry Storage'),
('MAEU7654321', 'Refrigerated');

-- Inserting Locations data
INSERT INTO yard_location (Bay, Row, Tier) VALUES
(1, 3, 3),
(2, 3, 2);

-- Inserting Schedule data
INSERT INTO ship_schedule (berth_id, mmsi, arrival, departure) VALUES
(1, '123456789', '2024-04-10 08:00:00', '2024-04-12 18:00:00'),
(2, '234567890', '2024-04-15 07:00:00', '2024-04-17 20:00:00');

-- Inserting load data
-- note: for the same ship and container, must ensure that the load_movement.start_time > ship_schedule.arrival and load_movement.end_time < ship_schedule.departure
INSERT INTO load_movement(berth_id, mmsi, start_time, end_time, iso_id, yard_bay, yard_row, yard_tier) VALUES
(1, '123456789', '2024-04-10 08:01:00', '2024-04-12 17:59:00', 'MSCU1234567', 1, 3, 3),
(2, '234567890', '2024-04-15 07:01:00', '2024-04-17 19:59:00', 'MAEU7654321',2, 3, 2);

-- Inserting unload data (assuming that loading and unloading was done in the same yard)
-- note: for the same ship and container, must ensure that unload_movement.start_time > ship_schedule.arrival and unload_movement.end_time < ship_schedule.departure
-- note: for the same ship and container, must ensure that unload_movement.start_time > load_movement.end_time also (i.e. CONTAINER CANNOT BE UNLOADED IF IT HAS NOT BEEN LOADED BEFOREHAND)
INSERT INTO unload_movement(berth_id, mmsi, start_time, end_time, iso_id, yard_bay, yard_row, yard_tier) VALUES
(1, '123456789', '2024-04-12 18:10:00', '2024-04-12 18:20:00', 'MSCU1234567', 1, 3, 3),
(2, '234567890', '2024-04-17 20:10:00', '2024-04-17 20:20:00', 'MAEU7654321',2, 3, 2);

-- Inserting transfer_movement data
-- note: for the same ship and container, must ensure that transfer_movement.start_time > ship_schedule.arrival and transfer_movement.end_time < ship_schedule.departure
INSERT INTO transfer_movement(start_time, end_time, iso_id, yard_bay, yard_row, yard_tier) VALUES
('2024-04-12 18:21:00', '2024-04-12 18:30:00', 'MSCU1234567',1, 3, 3),
('2024-04-17 20:21:00', '2024-04-17 20:30:00', 'MAEU7654321',2, 3, 2);