-- switch to DB and create tables

-- tables created:
-- 1. building
-- 2. parking_lot
-- 3. building_parking_lot (needs a diff table to connect them since it is an M:N relationship)
-- 4. restroom
-- 5. entrance
-- 6. amenity
-- 7. elevator
-- 8. elevator_floor (needs a diff table since mySQL doesnt handle multivalued attributes well)
-- 9. media_asset (for links to google drive photos)


USE colby_access;

CREATE TABLE building (
    building_id INT NOT NULL,
    building_name TEXT NOT NULL,
    `long` DOUBLE NOT NULL,
    lat DOUBLE NOT NULL,
    is_public BOOLEAN NOT NULL,
    description TEXT NOT NULL,
    address TEXT NOT NULL,
    PRIMARY KEY (building_id)
);

CREATE TABLE parking_lot (
    parking_lot_id INT NOT NULL,
    name TEXT NOT NULL,
    permit_type TEXT NOT NULL,
    total_ada INT NOT NULL,
    total_van_accessible INT NOT NULL,
    `long` DOUBLE NOT NULL,
    lat DOUBLE NOT NULL,
    lot_notes TEXT NOT NULL,
    PRIMARY KEY (parking_lot_id)
);

CREATE TABLE building_parking_lot (
    building_id INT NOT NULL,
    parking_lot_id INT NOT NULL,
    distance_in_miles DECIMAL(5, 2) NOT NULL,
    path_notes TEXT NOT NULL,
    PRIMARY KEY (building_id, parking_lot_id),
    FOREIGN KEY (building_id) REFERENCES building(building_id),
    FOREIGN KEY (parking_lot_id) REFERENCES parking_lot(parking_lot_id)
);

CREATE TABLE restroom (
    restroom_id INT NOT NULL,
    building_id INT NOT NULL,
    room_number VARCHAR(20) NOT NULL,
    floor_level INT NOT NULL,
    door_width_inches DECIMAL(4, 1) NOT NULL,
    designated_gender ENUM('WOMEN', 'MEN', 'ALL') NOT NULL,
    is_single_occupancy BOOLEAN NOT NULL,
    has_grab_bars BOOLEAN NOT NULL,
    is_ada_compliant BOOLEAN NOT NULL,
    transfer_side VARCHAR(20) NOT NULL,
    location_notes TEXT NOT NULL,
    PRIMARY KEY (restroom_id),
    FOREIGN KEY (building_id) REFERENCES building(building_id)
);

CREATE TABLE entrance (
    entrance_id INT NOT NULL,
    building_id INT NOT NULL,
    name TEXT NOT NULL,
    floor_level INT NOT NULL,
    door_width_inches DECIMAL(4, 1) NOT NULL,
    entrance_system TEXT NOT NULL,
    has_ramp BOOLEAN NOT NULL,
    ramp_slope_degrees DECIMAL(4, 2) NOT NULL,
    step_count INT NOT NULL,
    entrance_notes TEXT NOT NULL,
    PRIMARY KEY (entrance_id),
    FOREIGN KEY (building_id) REFERENCES building(building_id)
);

CREATE TABLE amenity (
    amenity_id INT NOT NULL,
    building_id INT NOT NULL,
    floor_level INT NOT NULL,
    type TEXT NOT NULL,
    description TEXT NOT NULL,
    is_accessible BOOLEAN NOT NULL,
    amenity_notes TEXT NOT NULL,
    PRIMARY KEY (amenity_id),
    FOREIGN KEY (building_id) REFERENCES building(building_id)
);

CREATE TABLE elevator (
    elevator_id INT NOT NULL,
    building_id INT NOT NULL,
    location_description TEXT NOT NULL,
    door_width_inches DECIMAL(4, 1) NOT NULL,
    has_braille BOOLEAN NOT NULL,
    has_audio_signals BOOLEAN NOT NULL,
    keycard_required BOOLEAN NOT NULL,
    elevator_notes TEXT NOT NULL,
    PRIMARY KEY (elevator_id),
    FOREIGN KEY (building_id) REFERENCES building(building_id)
);

CREATE TABLE elevator_floor (
    elevator_id INT NOT NULL,
    floor_level VARCHAR(10) NOT NULL,
    PRIMARY KEY (elevator_id, floor_level),
    FOREIGN KEY (elevator_id) REFERENCES elevator(elevator_id)
);

CREATE TABLE media_asset (
    asset_id INT NOT NULL,
    drive_file_id VARCHAR(255) NOT NULL,
    alt_text TEXT NOT NULL,
    caption TEXT,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    building_id INT NULL,
    parking_lot_id INT NULL,
    restroom_id INT NULL,
    entrance_id INT NULL,
    amenity_id INT NULL,
    elevator_id INT NULL,
    PRIMARY KEY (asset_id),
    FOREIGN KEY (building_id) REFERENCES building(building_id),
    FOREIGN KEY (parking_lot_id) REFERENCES parking_lot(parking_lot_id),
    FOREIGN KEY (restroom_id) REFERENCES restroom(restroom_id),
    FOREIGN KEY (entrance_id) REFERENCES entrance(entrance_id),
    FOREIGN KEY (amenity_id) REFERENCES amenity(amenity_id),
    FOREIGN KEY (elevator_id) REFERENCES elevator(elevator_id)
);