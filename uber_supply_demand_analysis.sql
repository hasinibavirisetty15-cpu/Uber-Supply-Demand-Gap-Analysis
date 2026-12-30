-- Uber Supply Demand Gap Analysis (SQLite)
-- Load: sqlite3 uber_analysis.db < sql/uber_supply_demand_analysis.sql
-- The script creates the table and provides tested analytical SELECT statements.
-- For a CSV import after creating the table, run: .mode csv then .import --skip 1 data/uber_requests_sql.csv uber_requests
DROP TABLE IF EXISTS uber_requests;
CREATE TABLE uber_requests (
  request_id INTEGER PRIMARY KEY,
  pickup_point TEXT NOT NULL,
  driver_id REAL,
  status TEXT NOT NULL,
  request_timestamp TEXT NOT NULL,
  drop_timestamp TEXT,
  request_date TEXT NOT NULL,
  request_hour INTEGER NOT NULL CHECK(request_hour BETWEEN 0 AND 23),
  request_day INTEGER NOT NULL,
  day_of_week TEXT NOT NULL,
  time_of_day TEXT NOT NULL,
  outcome_group TEXT NOT NULL
);
-- Data loading is separate. First execute the CREATE TABLE statements, then in sqlite3 CLI run:
-- .mode csv
-- .import --skip 1 data/uber_requests_sql.csv uber_requests
-- The 12-column import file is generated from the cleaned data in the same column order as this table.

-- 1. Overall record count and date range.
SELECT COUNT(*) AS total_requests, MIN(request_timestamp) AS first_request, MAX(request_timestamp) AS last_request FROM uber_requests;
-- 2. Status counts and shares.
SELECT status, COUNT(*) AS requests, ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM uber_requests),2) AS pct_total FROM uber_requests GROUP BY status ORDER BY requests DESC;
-- 3. KPI rates using all requests as denominator.
SELECT COUNT(*) AS total_requests, SUM(status='Trip Completed') AS completed, SUM(status='Cancelled') AS driver_cancelled, SUM(status='No Cars Available') AS no_cars, ROUND(1.0*SUM(status='Trip Completed')/COUNT(*),4) AS completion_rate, ROUND(1.0*SUM(status='Cancelled')/COUNT(*),4) AS cancellation_rate, ROUND(1.0*SUM(status='No Cars Available')/COUNT(*),4) AS no_cars_rate, ROUND(1.0*SUM(status<>'Trip Completed')/COUNT(*),4) AS operational_gap_rate FROM uber_requests;
-- 4. Hourly demand and outcome mix.
SELECT request_hour, COUNT(*) AS requests, SUM(status='Trip Completed') AS completed, SUM(status='Cancelled') AS cancelled, SUM(status='No Cars Available') AS no_cars, SUM(status<>'Trip Completed') AS unsuccessful FROM uber_requests GROUP BY request_hour ORDER BY request_hour;
-- 5. Peak request hours (ties are retained).
WITH h AS (SELECT request_hour,COUNT(*) n FROM uber_requests GROUP BY request_hour) SELECT request_hour,n FROM h WHERE n=(SELECT MAX(n) FROM h);
-- 6. Pickup-point totals, status shares and completion rate.
SELECT pickup_point, COUNT(*) AS requests, SUM(status='Trip Completed') AS completed, SUM(status='Cancelled') AS cancelled, SUM(status='No Cars Available') AS no_cars, ROUND(1.0*SUM(status='Trip Completed')/COUNT(*),4) AS completion_rate FROM uber_requests GROUP BY pickup_point ORDER BY requests DESC;
-- 7. Status by pickup point, useful for comparing where failures occur.
SELECT pickup_point,status,COUNT(*) AS requests FROM uber_requests GROUP BY pickup_point,status ORDER BY pickup_point,status;
-- 8. Time-of-day outcomes.
SELECT time_of_day,COUNT(*) AS requests,SUM(status='Trip Completed') AS completed,SUM(status='Cancelled') AS cancelled,SUM(status='No Cars Available') AS no_cars,ROUND(1.0*SUM(status<>'Trip Completed')/COUNT(*),4) AS unsuccessful_rate FROM uber_requests GROUP BY time_of_day ORDER BY CASE time_of_day WHEN 'Early Morning' THEN 1 WHEN 'Morning' THEN 2 WHEN 'Afternoon' THEN 3 WHEN 'Evening' THEN 4 ELSE 5 END;
-- 9. Driver cancellations by hour (Cancelled label only; no-car cases excluded).
SELECT request_hour,COUNT(*) AS driver_cancellations FROM uber_requests WHERE status='Cancelled' GROUP BY request_hour ORDER BY request_hour;
-- 10. Driver cancellations by pickup point and time period.
SELECT pickup_point,time_of_day,COUNT(*) AS driver_cancellations FROM uber_requests WHERE status='Cancelled' GROUP BY pickup_point,time_of_day ORDER BY driver_cancellations DESC;
-- 11. Unfulfilled demand by pickup point; this does not measure actual driver supply.
SELECT pickup_point,COUNT(*) AS requests,SUM(status IN ('Cancelled','No Cars Available')) AS unsuccessful,ROUND(1.0*SUM(status IN ('Cancelled','No Cars Available'))/COUNT(*),4) AS unsuccessful_rate FROM uber_requests GROUP BY pickup_point ORDER BY pickup_point;
-- 12. Unfulfilled indicator (cancelled + no cars) by hour.
SELECT request_hour,COUNT(*) AS requests,SUM(status IN ('Cancelled','No Cars Available')) AS unsuccessful,ROUND(1.0*SUM(status IN ('Cancelled','No Cars Available'))/COUNT(*),4) AS unsuccessful_rate FROM uber_requests GROUP BY request_hour ORDER BY request_hour;
-- 13. Daily request volume and outcome counts.
SELECT request_date,COUNT(*) AS requests,SUM(status='Trip Completed') AS completed,SUM(status='Cancelled') AS cancelled,SUM(status='No Cars Available') AS no_cars FROM uber_requests GROUP BY request_date ORDER BY request_date;
-- 14. Data quality: nulls in driver/drop timestamps are expected for unsuccessful requests.
SELECT COUNT(*) AS rows, SUM(driver_id IS NULL) AS missing_driver_id, SUM(drop_timestamp IS NULL) AS missing_drop_timestamp, COUNT(DISTINCT request_id) AS unique_request_ids FROM uber_requests;
-- 15. Validate that each request status belongs to the observed set.
SELECT status,COUNT(*) AS rows FROM uber_requests WHERE status NOT IN ('Trip Completed','Cancelled','No Cars Available') GROUP BY status;
-- 16. Status mix by time period and pickup location.
SELECT time_of_day,pickup_point,status,COUNT(*) AS requests FROM uber_requests GROUP BY time_of_day,pickup_point,status ORDER BY time_of_day,pickup_point,status;
