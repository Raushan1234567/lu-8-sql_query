-- Rides per day for the operations dashboard. Finance says 2 March is wrong.
SELECT (started_at AT TIME ZONE 'America/New_York')::date AS ride_date,
       count(*) AS rides,
       count(end_station_id) as with_end_station,
       count(*)-count(end_station_id) as no_end_station
FROM rides
WHERE ride_kind <> 'test'
   OR ride_kind IS NULL 
 group BY (started_at AT TIME ZONE 'America/New_York')::date
ORDER BY ride_date;
