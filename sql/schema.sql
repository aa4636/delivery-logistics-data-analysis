-- Schema for deliveries table (matches delivery_data_cleaned.csv)

CREATE TABLE IF NOT EXISTS deliveries (
    delivery_id REAL,
    delivery_partner TEXT,
    package_type TEXT,
    vehicle_type TEXT,
    delivery_mode TEXT,
    region TEXT,
    weather_condition TEXT,
    distance_km REAL,
    package_weight_kg REAL,
    delivery_time_hours TEXT,
    expected_time_hours TEXT,
    delayed TEXT,
    delivery_status TEXT,
    delivery_rating INTEGER,
    delivery_cost REAL,
    delivery_time_hrs REAL,
    expected_time_hrs REAL,
    delivery_time_min REAL,
    expected_time_min REAL,
    delay_minutes REAL,
    is_delayed INTEGER,
    city TEXT,
    zone TEXT
);
