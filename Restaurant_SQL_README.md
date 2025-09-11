# 🍽️ Restaurant Operations Analysis

This project analyzes **restaurant order and menu data** using SQL to uncover insights on customer preferences, spending habits, and opportunities for menu development.

---

## 🎯 Objective

The objective of this analysis is to answer key business questions related to:

- Item popularity and demand by category  
- Customer spending patterns and high-value orders  
- Time-based order trends (hours, days, weeks)  
- Cuisine performance and opportunities for expansion  

---

## 📂 Project Structure

- **menu_items** table – details about each dish (name, category, price)  
- **order_details** table – customer order transactions  

---

## 🛠️ Tasks Completed

1. **Item Popularity Analysis**
   - Identified least and most ordered items.  
   - Classified items by menu categories to reveal top and bottom performers.  

2. **High-Value Order Analysis**
   - Investigated the largest spend orders.  
   - Broke down purchased items and calculated total spend per order.  

3. **Time-Based Trends**
   - Analyzed order frequency by hours, days, and weeks.  
   - Highlighted peak and off-peak periods to optimize staffing and promotions.  

4. **Cuisine Insights**
   - Compared performance across cuisines.  
   - Determined which cuisines had strongest demand and where expansion opportunities exist.  

---

## 📊 Key SQL Queries

Some representative queries used in this project include:

```sql
-- Count the number of items on the menu
SELECT COUNT(*) 
FROM menu_items;

-- Find the most and least expensive menu items
SELECT * 
FROM menu_items
ORDER BY price DESC;

-- Average dish price by category
SELECT category, AVG(price) AS Avg_Price
FROM menu_items
GROUP BY category;

-- Find the top orders with the most items
SELECT order_id, COUNT(item_id) AS num_items
FROM order_details
GROUP BY order_id
ORDER BY num_items DESC;

-- Identify the most and least ordered items
SELECT item_name, COUNT(order_details_id) AS num_purchases
FROM order_details od
LEFT JOIN menu_items mi ON od.item_id = mi.menu_item_id
GROUP BY item_name
ORDER BY num_purchases;
```

---

## 📈 Results

- **Item Popularity:** Certain categories (e.g., Italian) had consistently high demand, while others underperformed.  
- **Spending Behavior:** High-value orders often contained multiple items across categories.  
- **Time Trends:** Clear peak ordering hours and days were identified, showing opportunities for targeted promotions.  
- **Cuisine Insights:** Some cuisines significantly outperformed others, guiding future **menu development**.  

---

## ✅ Outcome

This analysis provided **actionable insights** into:

- Customer preferences  
- Peak order times  
- Profitable cuisines and menu items  

These findings can guide:  
- Menu development decisions  
- Marketing and promotional strategies  
- Operational improvements (staffing, supply planning)  

---

## 📌 Example Usage

Run the SQL scripts in your preferred SQL environment (MySQL, PostgreSQL, etc.) after loading the `menu_items` and `order_details` tables:

```sql
-- View dataset
SELECT * FROM menu_items;
SELECT * FROM order_details;

-- Get total number of orders
SELECT COUNT(*) FROM order_details;

-- Analyze top 5 highest spend orders
SELECT category, COUNT(item_id) AS num_items
FROM order_details od
LEFT JOIN menu_items mi ON od.item_id = mi.menu_item_id
WHERE order_id IN (440, 2075, 1957, 330, 2675)
GROUP BY category;
```

---
