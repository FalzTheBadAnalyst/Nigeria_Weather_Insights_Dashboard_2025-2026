
-- EXPLORATORY DATA ANALYSIS FOR WEATHER CONDITION ACROSS 5 CITIES IN NIGERIA

-- CLEAN DATASET
select *
from my_project.clean_weather_dataset;

-- MONTHLY TREND BY TEMPERATURE, HUMIDITY, WINDSPEED, RAINFALL AND PRESSURE

select a.month, a.avg_temperature, a.avg_humidity, a.avg_windspeed_kmh, a.avg_rainfall
from(
select month, extract(month from date) as month_number, cast(avg(temperature_c) as decimal(10,2)) as avg_temperature,
cast(avg("humidity_%") as decimal(10,2)) as avg_humidity, cast(avg(windspeed_kmh) as decimal(10,2)) as avg_windspeed_kmh,
cast(avg(rainfall_mm) as decimal(10,2)) as avg_rainfall
from my_project.clean_weather_dataset
group by month, month_number
order by 2) as a;


-- MONTHLY TREND BY WEATHER OCCURRENCE
with cte_monthly as (
select month,extract(month from date) as month_number,
sum(case when weather_condition = 'Rainy' then 1 else 0 end) as "Rainy",
sum(case when weather_condition = 'Sunny' then 1 else 0 end) as "Sunny",
sum(case when weather_condition =  'Stormy' then 1 else 0 end) as "Stormy",
sum(case when weather_condition =  'Cloudy' then 1 else 0 end) as "Cloudy",
sum(case when weather_condition = 'Windy' then 1 else 0 end) as "Windy"
from my_project.clean_weather_dataset
group by month, month_number
order by 2)
select  month, "Rainy", "Sunny", "Stormy", "Cloudy", "Windy"
from cte_monthly;

-- AVGERAGE TEMPERATURE, HUMIDITY, WINDSPEED, RAINFALL AND PRESSURE BY CITY

select city,  cast(avg(temperature_c) as decimal(10,2)) as avg_temperature, cast(avg("humidity_%") as decimal(10,2)) as avg_humidity,
cast(avg(windspeed_kmh) as decimal(10,2)) as avg_windspeed_kmh, cast(avg(rainfall_mm) as decimal(10,2)) as avg_rainfall, 
cast(avg(pressure_hpa) as decimal(10,2)) as avg_pressure_hpa
from my_project.clean_weather_dataset
group by city ;

-- WEATHER OCCURRENCE BY CITY
select city,
sum(case when weather_condition = 'Rainy' then 1 else 0 end) as "Rainy",
sum(case when weather_condition = 'Sunny' then 1 else 0 end) as "Sunny",
sum(case when weather_condition =  'Stormy' then 1 else 0 end) as "Stormy",
sum(case when weather_condition =  'Cloudy' then 1 else 0 end) as "Cloudy",
sum(case when weather_condition = 'Windy' then 1 else 0 end) as "Windy"
from my_project.clean_weather_dataset
group by city
;

-- WEATHER CONDITION OCCURENCE
select weather_condition, round(count(weather_condition)* 100/ sum(count(weather_condition)) over(),2) as occurrence
from my_project.clean_weather_dataset
group by weather_condition
order by 2 desc;