CREATE TABLE rides (
  ride_id SERIAL PRIMARY KEY,
  rider_id INT REFERENCES riders(rider_id),
  driver_id INT REFERENCES drivers2(driver_id),
  request_time TEXT,
  pickup_time TEXT,
  dropoff_time TEXT,
  pickup_city VARCHAR(255),
  dropoff_city VARCHAR(255),
  distance_km REAL,
  status VARCHAR(255),
  fare REAL
);