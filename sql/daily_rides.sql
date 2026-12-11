-- Rides per day for the operations dashboard. Finance says 2 March is wrong.
SELECT started_at::date      AS ride_date,
       count(end_station_id) AS rides
FROM rides
WHERE ride_kind <> 'test'
GROUP BY started_at::date
ORDER BY ride_date;
