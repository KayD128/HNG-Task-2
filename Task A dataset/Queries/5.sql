-- Calculate the cancellation rate per city and identify which city had the highest cancellation rate?

WITH cancellation_by_city AS (
	SELECT
	    pickup_city,
	    COUNT(*) AS total_rides,
	    COUNT(*) FILTER (WHERE status = 'cancelled') AS cancelled_rides
	  FROM rides_trimmed
	  GROUP BY pickup_city
) SELECT
pickup_city,
total_rides,
cancelled_rides,
(cancelled_rides::numeric / total_rides) * 100 AS cancellation_rate
from cancellation_by_city
order by cancellation_rate desc
limit 1;

