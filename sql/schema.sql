PRAGMA foreign_keys = ON;
CREATE TABLE routes (route_id TEXT PRIMARY KEY, origin TEXT NOT NULL, destination TEXT NOT NULL, distance_km INTEGER, target_hours REAL);
CREATE TABLE vehicles (vehicle_id TEXT PRIMARY KEY, plate_no TEXT UNIQUE NOT NULL, fleet_type TEXT NOT NULL, capacity_tons REAL, fuel_budget_kes REAL);
CREATE TABLE trips (trip_id TEXT PRIMARY KEY, trip_date TEXT NOT NULL, route_id TEXT NOT NULL REFERENCES routes(route_id), vehicle_id TEXT NOT NULL REFERENCES vehicles(vehicle_id), cargo_tons REAL, freight_revenue_kes REAL, fuel_cost_kes REAL, toll_maintenance_kes REAL, actual_hours REAL);
