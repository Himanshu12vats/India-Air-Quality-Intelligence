-- ============================================================
-- INDIA AIR QUALITY INTELLIGENCE - SQL ANALYSIS (30 QUERIES)
-- Database : india_air_quality
-- Table    : air_quality
-- Columns  : country, state, city, station, last_update, latitude,
--            longitude, pollutant_id, pollutant_min, pollutant_max,
--            pollutant_avg
-- Standards used (CPCB NAAQS 24-hr): PM2.5 = 60, PM10 = 100,
--            NO2 = 80, SO2 = 80 (ug/m3)
-- ============================================================

USE india_air_quality;


-- ############################################################
-- SECTION A: DATA OVERVIEW
-- ############################################################

-- Q1. How many records are in the dataset?
SELECT COUNT(*) AS total_rows
FROM air_quality;

-- Q2. What is the geographic coverage (states, cities, stations)?
SELECT COUNT(DISTINCT state)        AS states,
       COUNT(DISTINCT city)         AS cities,
       COUNT(DISTINCT station)      AS stations,
       COUNT(DISTINCT pollutant_id) AS pollutants
FROM air_quality;

-- Q3. Which pollutants are tracked and how many readings does each have?
SELECT pollutant_id,
       COUNT(*) AS readings
FROM air_quality
GROUP BY pollutant_id
ORDER BY readings DESC;

-- Q4. How many monitoring stations does each state have?
SELECT state,
       COUNT(DISTINCT station) AS stations
FROM air_quality
GROUP BY state
ORDER BY stations DESC;

-- Q5. How recent is the data? (first and last update time)
SELECT MIN(last_update) AS earliest_update,
       MAX(last_update) AS latest_update
FROM air_quality;


-- ############################################################
-- SECTION B: DATA QUALITY CHECKS
-- ############################################################

-- Q6. Are there duplicate station + pollutant records?
SELECT station, pollutant_id, last_update, COUNT(*) AS duplicate_count
FROM air_quality
GROUP BY station, pollutant_id, last_update
HAVING COUNT(*) > 1;

-- Q7. Are there logically invalid rows (min > max, or avg outside range)?
SELECT COUNT(*) AS invalid_rows
FROM air_quality
WHERE pollutant_min > pollutant_max
   OR pollutant_avg < pollutant_min
   OR pollutant_avg > pollutant_max;

-- Q8. Which stations report fewer than 7 pollutants (incomplete stations)?
SELECT state, city, station,
       COUNT(DISTINCT pollutant_id) AS pollutants_reported
FROM air_quality
GROUP BY state, city, station
HAVING COUNT(DISTINCT pollutant_id) < 7
ORDER BY pollutants_reported ASC
LIMIT 20;


-- ############################################################
-- SECTION C: POLLUTANT ANALYSIS
-- ############################################################

-- Q9. What is the average, minimum and maximum level of each pollutant?
SELECT pollutant_id,
       ROUND(AVG(pollutant_avg), 1) AS avg_value,
       MIN(pollutant_avg)           AS lowest_avg,
       MAX(pollutant_avg)           AS highest_avg
FROM air_quality
GROUP BY pollutant_id
ORDER BY avg_value DESC;

-- Q10. What was the highest peak recorded for each pollutant, and where?
SELECT a.pollutant_id, a.pollutant_max AS peak_value, a.state, a.city, a.station
FROM air_quality a
JOIN (
    SELECT pollutant_id, MAX(pollutant_max) AS max_peak
    FROM air_quality
    GROUP BY pollutant_id
) m ON a.pollutant_id = m.pollutant_id AND a.pollutant_max = m.max_peak
ORDER BY a.pollutant_max DESC;

-- Q11. How much do readings swing within the period (max - min) per pollutant?
SELECT pollutant_id,
       ROUND(AVG(pollutant_max - pollutant_min), 1) AS avg_daily_swing
FROM air_quality
GROUP BY pollutant_id
ORDER BY avg_daily_swing DESC;

-- Q12. What is the PM2.5 to PM10 ratio by state? (high ratio = finer, more harmful particles)
SELECT state,
       ROUND(AVG(CASE WHEN pollutant_id = 'PM2.5' THEN pollutant_avg END), 1) AS avg_pm25,
       ROUND(AVG(CASE WHEN pollutant_id = 'PM10'  THEN pollutant_avg END), 1) AS avg_pm10,
       ROUND(AVG(CASE WHEN pollutant_id = 'PM2.5' THEN pollutant_avg END) /
             AVG(CASE WHEN pollutant_id = 'PM10'  THEN pollutant_avg END), 2) AS pm25_to_pm10_ratio
FROM air_quality
GROUP BY state
HAVING avg_pm25 IS NOT NULL AND avg_pm10 IS NOT NULL
ORDER BY pm25_to_pm10_ratio DESC;


-- ############################################################
-- SECTION D: GEOGRAPHIC RANKINGS
-- ############################################################

-- Q13. Which 10 states have the highest average PM2.5?
SELECT state,
       COUNT(DISTINCT station)      AS stations,
       ROUND(AVG(pollutant_avg), 1) AS avg_pm25
FROM air_quality
WHERE pollutant_id = 'PM2.5'
GROUP BY state
ORDER BY avg_pm25 DESC
LIMIT 10;

-- Q14. Which 10 states have the cleanest air (lowest average PM2.5)?
SELECT state,
       COUNT(DISTINCT station)      AS stations,
       ROUND(AVG(pollutant_avg), 1) AS avg_pm25
FROM air_quality
WHERE pollutant_id = 'PM2.5'
GROUP BY state
ORDER BY avg_pm25 ASC
LIMIT 10;

-- Q15. Which 10 cities have the highest average PM2.5?
SELECT state, city,
       COUNT(DISTINCT station)      AS stations,
       ROUND(AVG(pollutant_avg), 1) AS avg_pm25
FROM air_quality
WHERE pollutant_id = 'PM2.5'
GROUP BY state, city
ORDER BY avg_pm25 DESC
LIMIT 10;

-- Q16. Which 10 cities have the cleanest air (lowest average PM2.5)?
SELECT state, city,
       COUNT(DISTINCT station)      AS stations,
       ROUND(AVG(pollutant_avg), 1) AS avg_pm25
FROM air_quality
WHERE pollutant_id = 'PM2.5'
GROUP BY state, city
ORDER BY avg_pm25 ASC
LIMIT 10;

-- Q17. Which 10 individual stations are the most polluted (PM2.5)?
SELECT state, city, station,
       pollutant_avg AS pm25
FROM air_quality
WHERE pollutant_id = 'PM2.5'
ORDER BY pollutant_avg DESC
LIMIT 10;

-- Q18. Which 10 states have the highest average PM10?
SELECT state,
       COUNT(DISTINCT station)      AS stations,
       ROUND(AVG(pollutant_avg), 1) AS avg_pm10
FROM air_quality
WHERE pollutant_id = 'PM10'
GROUP BY state
ORDER BY avg_pm10 DESC
LIMIT 10;


-- ############################################################
-- SECTION E: COMPLIANCE WITH NATIONAL STANDARDS (NAAQS)
-- ############################################################

-- Q19. What share of stations in each state exceed the PM2.5 standard (60)?
SELECT state,
       COUNT(*)                                           AS stations,
       SUM(pollutant_avg > 60)                            AS above_standard,
       ROUND(100 * SUM(pollutant_avg > 60) / COUNT(*), 1) AS pct_above
FROM air_quality
WHERE pollutant_id = 'PM2.5'
GROUP BY state
HAVING COUNT(*) >= 3
ORDER BY pct_above DESC;

-- Q20. What share of stations in each state exceed the PM10 standard (100)?
SELECT state,
       COUNT(*)                                            AS stations,
       SUM(pollutant_avg > 100)                            AS above_standard,
       ROUND(100 * SUM(pollutant_avg > 100) / COUNT(*), 1) AS pct_above
FROM air_quality
WHERE pollutant_id = 'PM10'
GROUP BY state
HAVING COUNT(*) >= 3
ORDER BY pct_above DESC;

-- Q21. Which stations exceed BOTH the PM2.5 and PM10 standards?
SELECT state, city, station, pm25, pm10
FROM (
    SELECT state, city, station,
           MAX(CASE WHEN pollutant_id = 'PM2.5' THEN pollutant_avg END) AS pm25,
           MAX(CASE WHEN pollutant_id = 'PM10'  THEN pollutant_avg END) AS pm10
    FROM air_quality
    GROUP BY state, city, station
) s
WHERE pm25 > 60 AND pm10 > 100
ORDER BY pm25 DESC
LIMIT 20;

-- Q22. Nationally, what percentage of readings exceed the standard for each pollutant?
SELECT pollutant_id,
       COUNT(*) AS readings,
       SUM(CASE WHEN pollutant_id = 'PM2.5' AND pollutant_avg > 60  THEN 1
                WHEN pollutant_id = 'PM10'  AND pollutant_avg > 100 THEN 1
                WHEN pollutant_id = 'NO2'   AND pollutant_avg > 80  THEN 1
                WHEN pollutant_id = 'SO2'   AND pollutant_avg > 80  THEN 1
                ELSE 0 END) AS above_standard,
       ROUND(100 * SUM(CASE WHEN pollutant_id = 'PM2.5' AND pollutant_avg > 60  THEN 1
                            WHEN pollutant_id = 'PM10'  AND pollutant_avg > 100 THEN 1
                            WHEN pollutant_id = 'NO2'   AND pollutant_avg > 80  THEN 1
                            WHEN pollutant_id = 'SO2'   AND pollutant_avg > 80  THEN 1
                            ELSE 0 END) / COUNT(*), 1) AS pct_above
FROM air_quality
WHERE pollutant_id IN ('PM2.5', 'PM10', 'NO2', 'SO2')
GROUP BY pollutant_id
ORDER BY pct_above DESC;


-- ############################################################
-- SECTION F: AIR QUALITY CATEGORIES (CPCB PM2.5 BANDS)
-- Good 0-30 | Satisfactory 31-60 | Moderate 61-90 |
-- Poor 91-120 | Very Poor 121-250 | Severe 250+
-- ############################################################

-- Q23. How are all stations distributed across PM2.5 categories?
SELECT CASE WHEN pollutant_avg <= 30  THEN '1. Good'
            WHEN pollutant_avg <= 60  THEN '2. Satisfactory'
            WHEN pollutant_avg <= 90  THEN '3. Moderate'
            WHEN pollutant_avg <= 120 THEN '4. Poor'
            WHEN pollutant_avg <= 250 THEN '5. Very Poor'
            ELSE '6. Severe' END AS category,
       COUNT(*) AS stations,
       ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct_of_stations
FROM air_quality
WHERE pollutant_id = 'PM2.5'
GROUP BY category
ORDER BY category;

-- Q24. How many stations in each state fall in each PM2.5 category?
SELECT state,
       SUM(pollutant_avg <= 30)                         AS good,
       SUM(pollutant_avg > 30  AND pollutant_avg <= 60) AS satisfactory,
       SUM(pollutant_avg > 60  AND pollutant_avg <= 90) AS moderate,
       SUM(pollutant_avg > 90  AND pollutant_avg <= 120) AS poor,
       SUM(pollutant_avg > 120 AND pollutant_avg <= 250) AS very_poor,
       SUM(pollutant_avg > 250)                         AS severe
FROM air_quality
WHERE pollutant_id = 'PM2.5'
GROUP BY state
ORDER BY severe DESC, very_poor DESC;

-- Q25. Which cities have the most stations in the "Very Poor" or "Severe" bands?
SELECT state, city,
       COUNT(*) AS stations_very_poor_or_worse
FROM air_quality
WHERE pollutant_id = 'PM2.5' AND pollutant_avg > 120
GROUP BY state, city
ORDER BY stations_very_poor_or_worse DESC
LIMIT 15;


-- ############################################################
-- SECTION G: ADVANCED ANALYSIS
-- ############################################################

-- Q26. Rank all states by PM2.5 (window function)
SELECT state, avg_pm25,
       RANK() OVER (ORDER BY avg_pm25 DESC) AS pollution_rank
FROM (
    SELECT state, ROUND(AVG(pollutant_avg), 1) AS avg_pm25
    FROM air_quality
    WHERE pollutant_id = 'PM2.5'
    GROUP BY state
) t;

-- Q27. What is the most polluted city in each state? (ROW_NUMBER)
SELECT state, city, avg_pm25
FROM (
    SELECT state, city,
           ROUND(AVG(pollutant_avg), 1) AS avg_pm25,
           ROW_NUMBER() OVER (PARTITION BY state ORDER BY AVG(pollutant_avg) DESC) AS rn
    FROM air_quality
    WHERE pollutant_id = 'PM2.5'
    GROUP BY state, city
) t
WHERE rn = 1
ORDER BY avg_pm25 DESC;

-- Q28. Which states are above the national average PM2.5? (CTE)
WITH state_avg AS (
    SELECT state, AVG(pollutant_avg) AS avg_pm25
    FROM air_quality
    WHERE pollutant_id = 'PM2.5'
    GROUP BY state
),
national AS (
    SELECT AVG(pollutant_avg) AS national_avg
    FROM air_quality
    WHERE pollutant_id = 'PM2.5'
)
SELECT s.state,
       ROUND(s.avg_pm25, 1)                 AS avg_pm25,
       ROUND(n.national_avg, 1)             AS national_avg,
       ROUND(s.avg_pm25 - n.national_avg, 1) AS difference
FROM state_avg s
CROSS JOIN national n
WHERE s.avg_pm25 > n.national_avg
ORDER BY difference DESC;

-- Q29. How do the NCR cities compare across all pollutants?
SELECT city,
       ROUND(AVG(CASE WHEN pollutant_id = 'PM2.5' THEN pollutant_avg END), 1) AS pm25,
       ROUND(AVG(CASE WHEN pollutant_id = 'PM10'  THEN pollutant_avg END), 1) AS pm10,
       ROUND(AVG(CASE WHEN pollutant_id = 'NO2'   THEN pollutant_avg END), 1) AS no2,
       ROUND(AVG(CASE WHEN pollutant_id = 'SO2'   THEN pollutant_avg END), 1) AS so2,
       ROUND(AVG(CASE WHEN pollutant_id = 'OZONE' THEN pollutant_avg END), 1) AS ozone
FROM air_quality
WHERE city IN ('Delhi', 'Gurugram', 'Noida', 'Ghaziabad', 'Faridabad')
GROUP BY city
ORDER BY pm25 DESC;

-- Q30. Create a wide view (one row per station) for Power BI and further analysis
CREATE OR REPLACE VIEW station_pollutants AS
SELECT state, city, station, latitude, longitude,
       MAX(CASE WHEN pollutant_id = 'PM2.5' THEN pollutant_avg END) AS pm25,
       MAX(CASE WHEN pollutant_id = 'PM10'  THEN pollutant_avg END) AS pm10,
       MAX(CASE WHEN pollutant_id = 'NO2'   THEN pollutant_avg END) AS no2,
       MAX(CASE WHEN pollutant_id = 'SO2'   THEN pollutant_avg END) AS so2,
       MAX(CASE WHEN pollutant_id = 'CO'    THEN pollutant_avg END) AS co,
       MAX(CASE WHEN pollutant_id = 'OZONE' THEN pollutant_avg END) AS ozone,
       MAX(CASE WHEN pollutant_id = 'NH3'   THEN pollutant_avg END) AS nh3
FROM air_quality
GROUP BY state, city, station, latitude, longitude;

SELECT * FROM station_pollutants LIMIT 10;
