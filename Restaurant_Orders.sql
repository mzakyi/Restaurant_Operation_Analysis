'Restaurant Operations Analysis:'
'Objective:'
-- Analyze restaurant order data to uncover insights on customer preferences, spending habits, and opportunities for menu development.

'Tasks Completed'
-- Item Popularity Analysis 
-- Identified the least and most ordered items.
--Classified them by menu categories to understand which types of items performed best or worst.
-- High-Value Order Analysis
-- Investigated the largest spend orders.
-- Broke down which items were purchased and calculated the total spend per order.

'Time-Based Trends'
-- Analyzed order frequency across different times (hours, days, or weeks).
-- Highlighted periods with more or fewer orders, helping optimize staffing and promotions.
-- Cuisine Insights
-- Compared performance across different cuisines.
-- Determined which cuisines had the strongest demand and recommended where to expand the menu.

'Outcome' 
-- The analysis provided actionable insights into customer preferences, peak order times, and profitable cuisines. These findings can guide menu development, marketing strategies, and operational improvements.


-- 1. View the menu_items table.
Select * 
From menu_items mi 

-- 2. Find the number of items on the menu. 
Select Count(*)
From menu_items mi 

-- 3. What are the least and most expensive items on the menu?
Select * 
from menu_items mi 
Order by price desc;

-- 4. How many Italian dishes are on the menu?
Select Count(*) 
From menu_items mi 
Where category = 'Italian';

-- 5. How many dishes are in each category?
Select category, count(mi.menu_item_id ) as Num_dishes
From menu_items mi
group by category

-- 6. What is the average dish price within each category?
Select category, Avg(mi.price ) as Avg_Price
From menu_items mi
group by category


-- 7.View the order_details table. 
Select * 
From order_details;

-- 8. What is the date range of the table?
Select *
From order_details
Order by order_date;

-- 9. How many orders were made within this date range?
Select Count(*)
From order_details;

-- 10. Which orders had the  most number of items?
Select order_id, Count(item_id) as num_items
from order_details
group by order_id;


-- 11.  Which orders had the most number of items?
Select Count(*) 
From 
(Select order_id, Count(item_id) as num_items
From order_details
group by order_details.order_id 
Having num_items > 12) as num_orders;

-- 12. Combine the menu_items and order_details tables into a single table.
Select * From menu_items;
Select * From order_details;

Select* 
From order_details od LEFT JOIN menu_items mi 
	on od.item_id _id = mi.mi.menu_item_id
		

-- 13. What were the least and most ordered items? What categories were they in?
Select item_name,Count(order_details_id) as num_purchases
From order_details od 
Left Join menu_items mi
	On od.item_id = mi.menu_item_id
Group by item_name
Order by num_purchases ; 
	
-- 14. What were the top 5 orders that spent the most money? 
Select * 
From order_details od 
Left Join menu_items mi
	On od.item_id = mi.menu_item_id;

-- 15. View the details of the highest spend order. What insights can you gather from the 
SELECT category, Count(item_id) as num_items
From order_details od
Left Join menu_items mi
	On od.item_id = mi.menu_item_id
Where order_id = 440
Group by category;


-- 16. View the details of the top 5 highest spend orders. What insights can you gather
SELECT category, Count(item_id) as num_items
From order_details od
Left Join menu_items mi
	On od.item_id = mi.menu_item_id
Where order_id IN (440,2075,1957,330, 2675)
Group by category;









