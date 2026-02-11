-- Find the top 10 longest rides (by distance), 
-- including driver name, rider name, pickup/dropoff cities, and payment method.

	select 
	d.name as driver_name, rr.name as rider_name, r.pickup_city, r.dropoff_city, p.method as payment_method, r.distance_km
	from rides_trimmed r
	join payments_trimmed p
	on r.ride_id = p.ride_id
	join riders_trimmed rr
	on rr.rider_id = r.rider_id
	join drivers_trimmed d
	on d.driver_id = r.driver_id
	where p.amount > 0
	order by r.distance_km desc
	limit 10;