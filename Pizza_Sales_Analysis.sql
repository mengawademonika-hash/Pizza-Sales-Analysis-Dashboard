create database  pizza_db;
use pizza_db;
select*from pizza_db.pizza_sales;

select sum(total_price)as Total_Revenue from pizza_db.pizza_sales;

select*from pizza_db.pizza_sales;

select sum(total_price)/count(distinct order_id) as Avg_Order_Value from pizza_db.pizza_sales;

select sum(quantity)as Total_Pizza_Sold from pizza_db.pizza_sales;

select count(distinct  order_id)as Total_Orders from pizza_db.pizza_sales;

select  sum(quantity)/count(distinct order_id)as Average_Pizzas_Per_Order from pizza_db.pizza_sales;

#charts
select dayname(str_to_date(order_date,'%d-%m-%y'))as Order_Day,
count(distinct order_id)as Total_Orders
from pizza_db.pizza_sales
group by Order_Day;

select hour(order_time)as Order_Hours,
count(distinct order_id)as Total_Orders 
from pizza_db.pizza_sales
 group by  hour(order_time);
 
 select pizza_category,
 sum(total_price)as Total_Sales,
 sum(total_price)*100/
 (select sum(total_price)
 from  pizza_db.pizza_sales 
 where month(str_to_date(order_date,'%d-%m-%y'))=1)as Total_PCT
 from  pizza_db.pizza_sales
 where month(str_to_date(order_date,'%d-%m-%y'))=1
 group by pizza_category;
 
 select pizza_size,
 cast(sum(total_price) as decimal(10,2))as Total_Sales,
 cast(sum(total_price)*100/
 (select sum(total_price)
 from  pizza_db.pizza_sales )as decimal(10,2))as Total_PCT
 from  pizza_db.pizza_sales
 where quarter(str_to_date(order_date,'%d-%m-%y'))=1
 group by pizza_size
 order by Total_PCT Desc;
 
select pizza_category,sum(quantity)as Total_Pizzas_Sold
 from pizza_db.pizza_sales
group by pizza_category;

select  pizza_name,sum(quantity)as Total_Pizzas_Sold
from pizza_db.pizza_sales
group by pizza_name
order by sum(quantity) desc
limit 5;

select  pizza_name,sum(quantity)as Total_Pizzas_Sold
from pizza_db.pizza_sales
where month(str_to_date(order_date,'%d-%m-%y'))=8
group by pizza_name
order by sum(quantity) asc
limit 5;
 
 
 