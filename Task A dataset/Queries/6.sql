-- Identify riders who have taken more than 10 rides but never paid with cash.

with query_table as (
	select rr.rider_id, rr.name, count(r.ride_id) as number_of_rides
		from rides_trimmed r
		join payments_trimmed p
		on r.ride_id = p.ride_id
		join riders_trimmed rr
		on rr.rider_id = r.rider_id
		where p.amount > 0 and p.method <> 'cash'
		group by rr.rider_id, rr.name
		)
select *
from query_table
where number_of_rides > 10;

