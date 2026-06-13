-- 1. Identify the top 3 cities with the highest number of customers to determine 
-- key markets for targeted marketing and logistic optimization.

select location,
count(*) as number_of_cutromer
from customers
group by location
order by number_of_cutromer desc
limit 3;

-- 2. Determine how many customers fall into each order frequency category based on the number of orders they have placed.
-- Using the Orders table, calculate the number of customers who placed 1 order, 2 orders, 3 orders, etc.

with cte as(
select customer_id, 
count(*) as NumberOfOrders
from orders
group by customer_id)

select NumberOfOrders,
count(*) as CustomerCount
from cte
group by NumberOfOrders
order by NumberOfOrders;

-- 3. Identify products where the average purchase quantity per order is 2 but with 
-- a high total revenue, suggesting premium product trends.

select product_id,
avg(quantity) as AvgQuantity,
sum(quantity * price_per_unit) as TotalRevenue
from orderdetails
group by product_id
having avg(quantity)= 2
order by TotalRevenue desc;

-- 4.For each product category, calculate the unique number of customers purchasing from it. 
-- This will help understand which categories have wider appeal across the customer base.

select p.category,
count( distinct o.customer_id) as unique_customers
from products p
join orderdetails od on p.product_id=od.product_id
join orders o on od.order_id=o.order_id
group by p.category
order by unique_customers desc;

-- 5.Analyze the month-on-month percentage change in total sales to identify growth trends.
with cte as(
select date_format(order_date ,"%Y-%m") as Month,
sum(total_amount) as TotalSales
from orders
group by date_format(order_date ,"%Y-%m"))

select Month,
TotalSales,
round((totalSales - lag(TotalSales) over (order by Month))/lag(TotalSales) over (order by Month)*100,2) as PercentChange
from cte;

-- 6.Examine how the average order value changes month-on-month. Insights can 
-- guide pricing and promotional strategies to enhance order value.
with cte as(
select date_format(order_date,"%Y-%m") Month,
round(avg(total_amount),2) as AvgOrderValue
from orders
group by date_format(order_date,"%Y-%m"))

select Month,
AvgOrderValue,
round((AvgOrderValue - Lag(AvgOrderValue) over (order by Month)),2) as  ChangeInValue
from cte
order by ChangeInValue desc;

-- 7. Based on sales data, identify products with the fastest turnover rates, 
-- suggesting high demand and the need for frequent restocking.

select product_id, 
Count(*) as SalesFrequency
from orderdetails
Group by product_id
order by SalesFrequency desc
limit 5;


-- 8. List products purchased by less than 40% of the customer base, indicating potential 
-- mismatches between inventory and customer interest.

select p.product_id,
p.name,
count(DISTINCT c.customer_id) as  UniqueCustomersCount
from products p
left join orderdetails od on p.product_id=od.product_id
left join orders o on od.order_id=o.order_id
left join customers c on o.customer_id=c.customer_id
group by p.product_id,
p.name 
having count(DISTINCT c.customer_id) < 
0.4 * (select count(DISTINCT customer_id) from customers);


-- 9. Evaluate the month-on-month growth rate in the customer base to understand the effectiveness 
-- of marketing campaigns and market expansion efforts.
with cte as (
select customer_id,
date_format(min(order_date), '%Y-%m') as FirstPurchaseMonth
from orders
group by customer_id)

select FirstPurchaseMonth,
count(*) as TotalNewCustomers
from cte 
group by FirstPurchaseMonth
order by FirstPurchaseMonth;

-- 10. Identify the months with the highest sales volume, aiding in planning for stock levels, 
-- marketing efforts, and staffing in anticipation of peak demand periods. 

select date_format(order_date ,'%Y-%m') as Month,
sum(total_amount) as TotalSales
from orders
group by date_format(order_date ,'%Y-%m')
order by TotalSales desc
limit 3;

select*
from orders;





























































































































