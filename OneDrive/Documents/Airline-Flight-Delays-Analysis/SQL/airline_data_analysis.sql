SELECT * FROM airline_analysis.airline_delay_final;
USE airline_analysis;

SELECT *
FROM airline_delay_final
LIMIT 10;

SELECT COUNT(*) AS total_records
FROM airline_delay_final;

SELECT COUNT(DISTINCT airport_code) AS total_airports
FROM airline_delay_final;

/* Query 1: Check table structure */
DESCRIBE airline_delay_final;

/*Query 2: Check missing values */
SELECT
    SUM(airport_code IS NULL) AS missing_airport_code,
    SUM(airport_name IS NULL) AS missing_airport_name,
    SUM(year IS NULL) AS missing_year,
    SUM(month IS NULL) AS missing_month,
    SUM(flights_total IS NULL) AS missing_total_flights
FROM airline_delay_final;

/*Query 3: Check duplicate airport-month records */
SELECT
    airport_code,
    year,
    month,
    COUNT(*) AS duplicate_count
FROM airline_delay_final
GROUP BY airport_code, year, month
HAVING COUNT(*) > 1;

/* Query 4: Check invalid flight records */
SELECT *
FROM airline_delay_final
WHERE flights_total < 0
   OR flights_delayed < 0
   OR flights_on_time < 0
   OR flights_diverted < 0
   OR total_delay_minutes < 0;
   
/* Q1. What is the total number of flights in the dataset? */
SELECT
    SUM(flights_total) AS total_flights,
    SUM(flights_delayed) AS delayed_flights,
    SUM(flights_on_time) AS on_time_flights,
    SUM(flights_diverted) AS diverted_flights
FROM airline_delay_final;   

/* Q2. Which airports are included in the dataset? */
SELECT DISTINCT
    airport_code,
    airport_name
FROM airline_delay_final
ORDER BY airport_code;

/*Q3. Which airports have the highest number of flights? */
SELECT
    airport_code,
    airport_name,
    SUM(flights_total) AS total_flights
FROM airline_delay_final
GROUP BY airport_code, airport_name
ORDER BY total_flights DESC
LIMIT 10;

/* Q4. Which airports have the highest number of delayed flights? */
SELECT
    airport_code,
    airport_name,
    SUM(flights_delayed) AS delayed_flights
FROM airline_delay_final
GROUP BY airport_code, airport_name
ORDER BY delayed_flights DESC
LIMIT 10;

/*Q5. What is the overall flight delay percentage?*/
SELECT
    ROUND(
        SUM(flights_delayed) * 100.0 /
        NULLIF(SUM(flights_total), 0), 2
    ) AS delay_percentage
FROM airline_delay_final;

/* Q6. Which airports have the highest delay percentage? */
SELECT
    airport_code,
    airport_name,
    SUM(flights_total) AS total_flights,
    SUM(flights_delayed) AS delayed_flights,
    ROUND(
        SUM(flights_delayed) * 100.0 /
        NULLIF(SUM(flights_total), 0), 2
    ) AS delay_percentage
FROM airline_delay_final
GROUP BY airport_code, airport_name
HAVING SUM(flights_total) >= 10000
ORDER BY delay_percentage DESC
LIMIT 10;

/* Q7. Which months have the highest flight delays? */
SELECT
    month,
    month_name,
    SUM(flights_delayed) AS delayed_flights,
    SUM(flights_total) AS total_flights,
    ROUND(
        SUM(flights_delayed) * 100.0 /
        NULLIF(SUM(flights_total), 0), 2
    ) AS delay_percentage
FROM airline_delay_final
GROUP BY month, month_name
ORDER BY delay_percentage DESC;

/* Q8. What is the yearly flight performance? */
SELECT
    year,
    SUM(flights_total) AS total_flights,
    SUM(flights_delayed) AS delayed_flights,
    SUM(flights_on_time) AS on_time_flights,
    ROUND(
        SUM(flights_on_time) * 100.0 /
        NULLIF(SUM(flights_total), 0), 2
    ) AS on_time_percentage
FROM airline_delay_final
GROUP BY year
ORDER BY year;

/* Q9. Which airports have the best on-time performance? */
SELECT
    airport_code,
    airport_name,
    SUM(flights_total) AS total_flights,
    ROUND(
        SUM(flights_on_time) * 100.0 /
        NULLIF(SUM(flights_total), 0), 2
    ) AS on_time_percentage
FROM airline_delay_final
GROUP BY airport_code, airport_name
HAVING SUM(flights_total) >= 10000
ORDER BY on_time_percentage DESC
LIMIT 10;

/* Q10. Which year and month recorded the highest delay volume? */
SELECT
    year,
    month,
    month_name,
    SUM(flights_delayed) AS delayed_flights
FROM airline_delay_final
GROUP BY year, month, month_name
ORDER BY delayed_flights DESC
LIMIT 10;

/*Q11. What are the major causes of flight delays? */
SELECT
    'Carrier' AS delay_cause,
    SUM(carrier_delays) AS total_delays
FROM airline_delay_final

UNION ALL

SELECT
    'Late Aircraft',
    SUM(late_aircraft_delays)
FROM airline_delay_final

UNION ALL

SELECT
    'National Aviation System',
    SUM(nas_delays)
FROM airline_delay_final

UNION ALL

SELECT
    'Security',
    SUM(security_delays)
FROM airline_delay_final

UNION ALL

SELECT
    'Weather',
    SUM(weather_delays)
FROM airline_delay_final

ORDER BY total_delays DESC;

/* Q12. Which delay category contributes the most delay minutes?*/
SELECT 'Carrier' AS cause,
       SUM(carrier_delay_minutes) AS delay_minutes
FROM airline_delay_final

UNION ALL

SELECT 'Late Aircraft',
       SUM(late_aircraft_delay_minutes)
FROM airline_delay_final

UNION ALL

SELECT 'National Aviation System',
       SUM(nas_delay_minutes)
FROM airline_delay_final

UNION ALL

SELECT 'Security',
       SUM(security_delay_minutes)
FROM airline_delay_final

UNION ALL

SELECT 'Weather',
       SUM(weather_delay_minutes)
FROM airline_delay_final

ORDER BY delay_minutes DESC;

/* Q13. Which airports have the highest average delay minutes per delayed flight? */

SELECT
    airport_code,
    airport_name,
    SUM(flights_delayed) AS delayed_flights,
    SUM(total_delay_minutes) AS total_delay_minutes,
    ROUND(
        SUM(total_delay_minutes) /
        NULLIF(SUM(flights_delayed), 0), 2
    ) AS average_delay_minutes
FROM airline_delay_final
GROUP BY airport_code, airport_name
HAVING SUM(flights_delayed) >= 100
ORDER BY average_delay_minutes DESC
LIMIT 10;

/* Q14. How much does each delay cause contribute to total delay minutes? */

WITH delay_breakdown AS (
    SELECT 'Carrier' AS cause,
           SUM(carrier_delay_minutes) AS minutes
    FROM airline_delay_final

    UNION ALL

    SELECT 'Late Aircraft',
           SUM(late_aircraft_delay_minutes)
    FROM airline_delay_final

    UNION ALL

    SELECT 'National Aviation System',
           SUM(nas_delay_minutes)
    FROM airline_delay_final

    UNION ALL

    SELECT 'Security',
           SUM(security_delay_minutes)
    FROM airline_delay_final

    UNION ALL

    SELECT 'Weather',
           SUM(weather_delay_minutes)
    FROM airline_delay_final
)

SELECT
    cause,
    minutes,
    ROUND(
        minutes * 100.0 /
        NULLIF(SUM(minutes) OVER (), 0), 2
    ) AS contribution_percentage
FROM delay_breakdown
ORDER BY minutes DESC;

/* Q15. Which airports have the highest diversion percentage? */

SELECT
    airport_code,
    airport_name,
    SUM(flights_diverted) AS diverted_flights,
    SUM(flights_total) AS total_flights,
    ROUND(
        SUM(flights_diverted) * 100.0 /
        NULLIF(SUM(flights_total), 0), 3
    ) AS diversion_percentage
FROM airline_delay_final
GROUP BY airport_code, airport_name
HAVING SUM(flights_total) >= 10000
ORDER BY diversion_percentage DESC
LIMIT 10;

/* Q16. Rank airports by delayed flights using RANK(). */

WITH airport_ranking AS (
    SELECT
        airport_code,
        airport_name,
        SUM(flights_delayed) AS delayed_flights
    FROM airline_delay_final
    GROUP BY airport_code, airport_name
)

SELECT
    airport_code,
    airport_name,
    delayed_flights,
    RANK() OVER (
        ORDER BY delayed_flights DESC
    ) AS airport_rank
FROM airport_ranking
ORDER BY airport_rank;

/* Q17. Find the top three airports by delayed flights in each year.*/

WITH yearly_airport AS (
    SELECT
        year,
        airport_code,
        SUM(flights_delayed) AS delayed_flights
    FROM airline_delay_final
    GROUP BY year, airport_code
),

ranked_airports AS (
    SELECT
        year,
        airport_code,
        delayed_flights,
        DENSE_RANK() OVER (
            PARTITION BY year
            ORDER BY delayed_flights DESC
        ) AS ranking
    FROM yearly_airport
)

SELECT *
FROM ranked_airports
WHERE ranking <= 3
ORDER BY year, ranking;

/* Q18. Calculate year-over-year flight delay growth.*/

WITH yearly_delay AS (
    SELECT
        year,
        SUM(flights_delayed) AS delayed_flights
    FROM airline_delay_final
    GROUP BY year
),

yearly_comparison AS (
    SELECT
        year,
        delayed_flights,
        LAG(delayed_flights) OVER (
            ORDER BY year
        ) AS previous_year_delays
    FROM yearly_delay
)

SELECT
    year,
    delayed_flights,
    previous_year_delays,
    ROUND(
        (delayed_flights - previous_year_delays)
        * 100.0 /
        NULLIF(previous_year_delays, 0), 2
    ) AS growth_percentage
FROM yearly_comparison
ORDER BY year;

/* Q19. Classify airports based on their delay percentage. */

WITH airport_performance AS (
    SELECT
        airport_code,
        airport_name,
        SUM(flights_total) AS total_flights,
        ROUND(
            SUM(flights_delayed) * 100.0 /
            NULLIF(SUM(flights_total), 0), 2
        ) AS delay_percentage
    FROM airline_delay_final
    GROUP BY airport_code, airport_name
)

SELECT
    airport_code,
    airport_name,
    total_flights,
    delay_percentage,
    CASE
        WHEN delay_percentage < 15 THEN 'Excellent'
        WHEN delay_percentage < 25 THEN 'Good'
        WHEN delay_percentage < 35 THEN 'Average'
        ELSE 'Needs Improvement'
    END AS performance_category
FROM airport_performance
WHERE total_flights >= 10000
ORDER BY delay_percentage DESC;

/* Q20. Identify the leading delay cause for every airport. */

WITH airport_causes AS (
    SELECT airport_code,
           'Carrier' AS cause,
           SUM(carrier_delays) AS delay_count
    FROM airline_delay_final
    GROUP BY airport_code

    UNION ALL

    SELECT airport_code,
           'Late Aircraft',
           SUM(late_aircraft_delays)
    FROM airline_delay_final
    GROUP BY airport_code

    UNION ALL

    SELECT airport_code,
           'National Aviation System',
           SUM(nas_delays)
    FROM airline_delay_final
    GROUP BY airport_code

    UNION ALL

    SELECT airport_code,
           'Security',
           SUM(security_delays)
    FROM airline_delay_final
    GROUP BY airport_code

    UNION ALL

    SELECT airport_code,
           'Weather',
           SUM(weather_delays)
    FROM airline_delay_final
    GROUP BY airport_code
),

ranked_causes AS (
    SELECT
        airport_code,
        cause,
        delay_count,
        RANK() OVER (
            PARTITION BY airport_code
            ORDER BY delay_count DESC
        ) AS cause_rank
    FROM airport_causes
)

SELECT
    airport_code,
    cause,
    delay_count
FROM ranked_causes
WHERE cause_rank = 1
ORDER BY airport_code;


/* Create a reusable SQL view */

CREATE OR REPLACE VIEW airport_performance_view AS

SELECT
    airport_code,
    airport_name,
    SUM(flights_total) AS total_flights,
    SUM(flights_delayed) AS delayed_flights,
    SUM(flights_on_time) AS on_time_flights,
    SUM(flights_diverted) AS diverted_flights,
    SUM(total_delay_minutes) AS total_delay_minutes,

    ROUND(
        SUM(flights_delayed) * 100.0 /
        NULLIF(SUM(flights_total), 0), 2
    ) AS delay_percentage,

    ROUND(
        SUM(flights_on_time) * 100.0 /
        NULLIF(SUM(flights_total), 0), 2
    ) AS on_time_percentage

FROM airline_delay_final

GROUP BY airport_code, airport_name;

/* Test the view: */
SELECT *
FROM airport_performance_view
ORDER BY delay_percentage DESC;

/* to compare delay percentages year over year: */

WITH yearly_stats AS (
    SELECT
        year,
        SUM(flights_delayed) AS delayed_flights,
        SUM(flights_total) AS total_flights
    FROM airline_delay_final
    GROUP BY year
),

yearly_rates AS (
    SELECT
        year,
        ROUND(
            delayed_flights * 100.0 /
            NULLIF(total_flights, 0), 2
        ) AS delay_rate
    FROM yearly_stats
)

SELECT
    year,
    delay_rate,
    LAG(delay_rate) OVER (ORDER BY year)
        AS previous_year_rate,
    ROUND(
        delay_rate -
        LAG(delay_rate) OVER (ORDER BY year), 2
    ) AS change_in_percentage_points
FROM yearly_rates
ORDER BY year;