-- How many riders who signed up in 2021 still took rides in 2024?

select 
count(distinct rr.name)
-- rr.name as rider_name, rr.signup_date, r.pickup_time
from rides_trimmed r
join payments_trimmed p
on r.ride_id = p.ride_id
join riders_trimmed rr
on rr.rider_id = r.rider_id
join drivers_trimmed d
on d.driver_id = r.driver_id
where p.amount > 0
and EXTRACT(YEAR FROM rr.signup_date) = 2021 
and EXTRACT(YEAR FROM r.pickup_time) = 2024;
