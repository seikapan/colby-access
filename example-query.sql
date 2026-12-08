use colby_access;

SELECT * FROM building;

SELECT * FROM parking_lot;

SELECT * FROM entrance;

-- Query for:
-- When searching for information about the Museum, one output section will
-- have information on the building's assigned parking lot. The query will be using the search term 'museum'.

SELECT parking_lot.name, parking_lot.permit_type, parking_lot.total_ada, parking_lot.total_van_accessible, parking_lot.lot_notes, building_parking_lot.distance_in_ft, building_parking_lot.path_notes
FROM parking_lot
JOIN building_parking_lot ON parking_lot.parking_lot_id = building_parking_lot.parking_lot_id
JOIN building ON building_parking_lot.building_id = building.building_id
WHERE building_name LIKE '%museum%';