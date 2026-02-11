-- Management wants to know the top 10 drivers that are qualified to receive bonuses using the criteria below;
-- at least 30 rides completed,
-- an average rating ≥ 4.5, and
-- a cancellation rate under 5%.

with driver_stats as (
	select d.driver_id,
	d.name,
	count(ride_id) as total_rides,
	COUNT(*) FILTER (WHERE r.status = 'completed') AS completed_rides,
    COUNT(*) FILTER (WHERE r.status = 'cancelled') AS cancelled_rides,
	ROUND(AVG(d.rating)::numeric, 2) AS avg_rating
	from drivers_trimmed d
  JOIN rides_trimmed r ON d.driver_id = r.driver_id
  GROUP BY d.driver_id, d.name
),
qualified_drivers as (
	select
	driver_id,
	name,
	total_rides,
	completed_rides,
	cancelled_rides,
	avg_rating,
	ROUND((cancelled_rides::numeric / total_rides) * 100, 2) AS cancellation_rate
	from driver_stats
)
select driver_id,
  name,
  -- total_rides,
  avg_rating,
  completed_rides,
  cancellation_rate 
  from qualified_drivers
  where avg_rating >= 4.5
  and completed_rides >=30
  and cancellation_rate < 5;
ORDER BY avg_rating DESC, total_rides DESC;