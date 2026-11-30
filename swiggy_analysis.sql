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

