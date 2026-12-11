SELECT
    ride_id,
    started_at,
    ride_kind,
    CASE
        WHEN ride_kind = 'test'
            THEN 'Meant to be dropped'
        WHEN ride_kind IS NULL
            THEN 'Dropped by mistake'
    END AS why_dropped
FROM rides
WHERE ride_kind = 'test'
   OR ride_kind IS NULL
ORDER BY started_at;
