-- Find the top 3 drivers in each city by total revenue earned between June 2021 and Dec 2024. 
-- If a driver has multiple cities, count revenue where they picked up passengers in that city.
-- driver_id, driver_name, total amount paid, by city (use trimmed)

WITH driver_revenue AS (
  SELECT
    d.driver_id,
    d.name,
    d.city,
    SUM(p.amount) AS total_revenue
  FROM drivers_trimmed d
  JOIN rides_cleaned r ON d.driver_id = r.driver_id
  JOIN payments_cleaned p ON r.ride_id = p.ride_id
  WHERE r.pickup_time BETWEEN '2021-06-01' AND '2024-12-31'
  GROUP BY d.driver_id, d.name, d.city
),
-- select * from driver_revenue;
ranked_drivers AS (
  SELECT
    driver_id,
    name,
    city,
    total_revenue,
    RANK() OVER (PARTITION BY city ORDER BY total_revenue DESC) AS rank_by_city
  FROM driver_revenue
)
-- select * from ranked_drivers;
SELECT
  driver_id,
  name,
  city,
  total_revenue,
  rank_by_city
FROM ranked_drivers
WHERE rank_by_city <= 3
ORDER BY city, rank_by_city;