-- Cyclistic Bike Share Analysis
-- Author: Dency Yesudas
-- Database: PostgreSQL


-- Preview the dataset

SELECT *
FROM trips
LIMIT 10;

--Dataset Size

SELECT COUNT(*)
FROM trips;


--Check for Duplicate Ride IDs

SELECT ride_id,
COUNT(*)
FROM trips
GROUP BY ride_id
HAVING COUNT(*) > 1;


--Check for Missin Values

SELECT
COUNT(*) FILTER (WHERE start_station_name IS NULL) AS missing_start_station,
COUNT(*) FILTER (WHERE end_station_name IS NULL) AS missing_end_station,
COUNT(*) FILTER (WHERE started_at IS NULL) AS missing_start_time,
COUNT(*) FILTER (WHERE ended_at IS NULL) AS missing_end_time
FROM trips;


-- Total rides by type

SELECT
member_casual,
COUNT(*) AS total_rides
FROM trips
GROUP BY member_casual
ORDER BY total_rides DESC;


-- Average ride

SELECT
member_casual,
ROUND(AVG(ride_length_minutes),2) AS avg_ride_duration
FROM trips
GROUP BY member_casual;



-- Bike preference by type

SELECT
member_casual,
rideable_type,
COUNT(*) AS total_rides
FROM trips
GROUP BY member_casual, rideable_type
ORDER BY member_casual, total_rides DESC;




SELECT
    CASE month
        WHEN 1 THEN 'Jan'
        WHEN 2 THEN 'Feb'
        WHEN 3 THEN 'Mar'
        WHEN 4 THEN 'Apr'
        WHEN 5 THEN 'May'
        WHEN 6 THEN 'Jun'
        WHEN 7 THEN 'Jul'
        WHEN 8 THEN 'Aug'
        WHEN 9 THEN 'Sep'
        WHEN 10 THEN 'Oct'
        WHEN 11 THEN 'Nov'
        WHEN 12 THEN 'Dec'
    END AS month_name,
    member_casual,
    COUNT(*) AS total_rides
FROM trips
GROUP BY month, member_casual
ORDER BY month;



SELECT column_name
FROM information_schema.columns
WHERE table_name = 'trips';


-- Preferred bike type

SELECT
    member_casual,
    rideable_type,
    COUNT(*) AS total_rides
FROM trips
GROUP BY member_casual, rideable_type
ORDER BY member_casual, total_rides DESC;


--Average ride duration

SELECT
    member_casual,
    ROUND(AVG(ride_length_minutes), 2) AS avg_ride_duration
FROM trips
GROUP BY member_casual
ORDER BY avg_ride_duration DESC;



-- Weekly ride demand

SELECT
day_name,
member_casual,
COUNT(*) AS total_rides
FROM trips
GROUP BY day_name, member_casual
ORDER BY
MIN(day_of_week);



-- Hourly ride demand

SELECT
hour,
member_casual,
COUNT(*) AS total_rides
FROM trips
GROUP BY hour, member_casual
ORDER BY hour;


--top 10 start station

SELECT
    start_station_name,
    COUNT(*) AS total_rides
FROM trips
GROUP BY start_station_name
ORDER BY total_rides DESC
LIMIT 10;



--top 10 end station

SELECT
    end_station_name,
    COUNT(*) AS total_rides
FROM trips
GROUP BY end_station_name
ORDER BY total_rides DESC
LIMIT 10;