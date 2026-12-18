CREATE DATABASE airline_analysis;

USE airline_analysis;
SHOW DATABASES;

CREATE TABLE IF NOT EXISTS airline_delay_final (

    airport_code VARCHAR(10),
    airport_name VARCHAR(255),

    time_label DATE,
    month INT,
    month_name VARCHAR(20),
    year INT,

    carrier_delays INT,
    late_aircraft_delays INT,
    nas_delays INT,
    security_delays INT,
    weather_delays INT,

    flights_delayed INT,
    flights_diverted INT,
    flights_on_time INT,
    flights_total INT,

    carrier_delay_minutes BIGINT,
    late_aircraft_delay_minutes BIGINT,
    nas_delay_minutes BIGINT,
    security_delay_minutes BIGINT,
    total_delay_minutes BIGINT,
    weather_delay_minutes BIGINT,

    Delay_Percentage DECIMAL(10,2),
    On_Time_Percentage DECIMAL(10,2),
    Diversion_Percentage DECIMAL(10,2),
    Average_Delay_Per_Flight DECIMAL(12,2)

);
