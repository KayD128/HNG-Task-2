-- For each driver, calculate their average monthly rides since signup. 
-- Who are the top 5 drivers with the highest consistency (most rides per active month)?

with driver_totalrides as (
	SELECT
	    d.driver_id, d.name,
	    COUNT(r.ride_id) AS total_rides,
	    DATE_PART('year', AGE(MAX(r.pickup_time), d.signup_date)) * 12 +
	    DATE_PART('month', AGE(MAX(r.pickup_time), d.signup_date)) AS months_active
		FROM drivers_trimmed d
		JOIN rides_cleaned r 
		ON d.driver_id = r.driver_id
		join riders_trimmed rr
		on rr.rider_id=r.rider_id
		join payments_cleaned p
		on r.ride_id = p.ride_id
	  	GROUP BY d.driver_id, d.name, d.signup_date
		order by total_rides desc)
SELECT
driver_id, name,
ROUND((total_rides / NULLIF(months_active, 0))::numeric, 2) AS avg_monthly_rides
FROM driver_totalrides
ORDER BY avg_monthly_rides DESC
LIMIT 5;