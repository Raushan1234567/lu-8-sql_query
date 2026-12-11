-- Rides after landing and typing. started_at is stored in UTC (timestamptz).
CREATE TABLE rides (
    ride_id         text PRIMARY KEY,
    started_at      timestamptz NOT NULL,
    duration_sec    integer,
    end_station_id  text,           -- NULL is allowed: e-bikes can be parked off-dock
    ride_kind       text            -- 'test' = staff test ride; NULL = older app, real ride
);

INSERT INTO rides VALUES
 ('R-2001', '2026-03-01 15:10+00',  740, 'JC005', 'normal'),
 ('R-2002', '2026-03-02 01:40+00',  615, 'HB101', 'normal'),
 ('R-2003', '2026-03-02 03:55+00',  980, NULL,    'normal'),
 ('R-2004', '2026-03-02 12:05+00',  420, 'JC009', 'normal'),
 ('R-2005', '2026-03-02 12:30+00',   45, 'JC009', 'test'),
 ('R-2006', '2026-03-02 13:15+00', 1310, 'JC034', NULL),
 ('R-2007', '2026-03-02 17:45+00',  530, NULL,    'normal'),
 ('R-2008', '2026-03-02 21:20+00',  860, 'JC005', NULL),
 ('R-2009', '2026-03-02 22:05+00',   30, 'HB101', 'test'),
 ('R-2010', '2026-03-03 02:15+00',  690, 'JC009', 'normal'),
 ('R-2011', '2026-03-03 04:50+00',  900, 'JC005', 'normal'),
 ('R-2012', '2026-03-03 13:00+00',  455, NULL,    'normal');
