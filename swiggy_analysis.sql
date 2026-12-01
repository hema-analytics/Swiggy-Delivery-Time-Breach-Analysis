create database swiggy_analysis;
use swiggy_analysis;

# Total number of orders
SELECT COUNT(*) as Total_orders
FROM swiggy;

# Average delivery time
select round(avg(`Time_taken(min)`),2) as Avg_time
from swiggy;

# maximum and minimum delivery time
select 
max(`Time_taken(min)`) as max_time,
min(`Time_taken(min)`) as min_time
from swiggy;

# Average delivery partner rating
select round(avg(Delivery_person_Ratings),2) as avg_rating
from swiggy;

# orders by traffic density
select Road_traffic_density,count(*) as total_orders
from swiggy
group by Road_traffic_density
order by total_orders desc;

# avg delivery time by weather
select round(avg(`Time_taken(min)`),2) as avg_delivery_time,
Weatherconditions
from swiggy
group by Weatherconditions
order by avg_delivery_time desc;

# average delivery time by city
select city,round(avg(`Time_taken(min)`),2) as avg_delivery_time
from swiggy
group by city
order by avg_delivery_time desc;

# Average delivery time by traffic density
select Road_traffic_density,round(avg(`Time_taken(min)`),2) as avg_delivery_time
from swiggy
group by Road_traffic_density
order by avg_delivery_time desc;

# Average delivery time by vehicle type
select Type_of_vehicle,round(avg(`Time_taken(min)`),2) as avg_delivery_time
from swiggy
group by Type_of_vehicle
order by avg_delivery_time desc;

# Average delivery time by vehicle condition
select Vehicle_condition,round(avg(`Time_taken(min)`),2) as avg_delivery_time
from swiggy
group by Vehicle_condition
order by avg_delivery_time desc;

# Average delivery time by number of multiple deliveries
select multiple_deliveries,round(avg(`Time_taken(min)`),2) as avg_delivery_time
from swiggy
group by multiple_deliveries
order by avg_delivery_time desc;

# Festival vs non-festival delivery performance
select Festival,COUNT(*) AS Total_Orders,
       ROUND(AVG(`Time_taken(min)`), 2) AS Avg_Delivery_Time
FROM swiggy
GROUP BY Festival;

# Rank cities by average delivery date
select city,round(avg(`Time_taken(min)`),2) as avg_delivery_time,
rank() over(order by avg(`Time_taken(min)`) desc) as city_rank
from swiggy
group by city;

# rank weather conditions by delivery time
select Weatherconditions,round(avg(`Time_taken(min)`),2) as avg_delivery_time,
rank() over(order by avg(`Time_taken(min)`)desc) as Weather_rank
from swiggy
group by Weatherconditions;

# compare each traffic category with overall average
select Road_traffic_density,round(avg(`Time_taken(min)`),2) as avg_delivery_time,
round(avg(`Time_taken(min)`) - (select avg(`Time_Taken(min)`)from swiggy),2) as difference
from swiggy
group by Road_traffic_density;

# identify delivery partners handling the most orders
select Delivery_person_ID,count(*) as Total_orders,
round(avg(`Time_taken(min)`),2) as avg_delivery_time
from swiggy 
group by Delivery_person_ID
ORDER BY TOTAL_ORDERS DESC
LIMIT 5;

# find the top 10 fastest delivery partners (min 10 orders)
select Delivery_person_ID,count(*) as Total_orders,
round(avg(`Time_taken(min)`),2) as avg_delivery_time
from swiggy
group by Delivery_person_ID
having count(*) >=10
order by avg_delivery_time 
limit 10;

# Delivery time category analysis
select case
when `Time_taken(min)` <=20 then 'Fast'
when `Time_taken(min)` <=30 then 'Moderate'
else 'Long'
end as Delivery_category,
count(*) as Total_orders
from swiggy
group by Delivery_category
order by Total_orders desc;

# Orders by weather and traffic combination
SELECT
    Weatherconditions,
    Road_traffic_density,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(`Time_taken(min)`), 2) AS Avg_Time
FROM swiggy
GROUP BY Weatherconditions, Road_traffic_density
ORDER BY Avg_Time DESC;

# Delivery performance by day
SELECT
    DAYNAME(STR_TO_DATE(Order_Date, '%d-%m-%Y')) AS Order_Day,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(`Time_taken(min)`), 2) AS Avg_Time
FROM swiggy
GROUP BY Order_Day
ORDER BY Avg_Time DESC;

# Orders by city and vehicle type
SELECT
    City,
    Type_of_vehicle,
    COUNT(*) AS Total_Orders
FROM swiggy
GROUP BY City, Type_of_vehicle
ORDER BY Total_Orders DESC;

# Orders taking more than 30 minutes
SELECT
    COUNT(*) AS Long_Delivery_Orders,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM swiggy), 2
    ) AS Long_Delivery_Percentage
FROM swiggy
WHERE `Time_taken(min)` > 30;

# Average delivery time by partner rating
SELECT
    Delivery_person_Ratings,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(`Time_taken(min)`), 2) AS Avg_Time
FROM swiggy
GROUP BY Delivery_person_Ratings
ORDER BY Delivery_person_Ratings DESC;

# Overall delivery performance summary
SELECT
    COUNT(*) AS Total_Orders,
    ROUND(AVG(`Time_taken(min)`), 2) AS Average_Time,
    MIN(`Time_taken(min)`) AS Fastest_Delivery,
    MAX(`Time_taken(min)`) AS Slowest_Delivery,
    ROUND(AVG(Delivery_person_Ratings), 2) AS Average_Rating
FROM swiggy;

