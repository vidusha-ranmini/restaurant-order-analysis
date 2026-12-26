--1. Combine the menu_item and order_details tables into a single table
SELECT * FROM menu_items;
SELECT * FROM order_details;

SELECT * FROM order_details od LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id

--2. What were the leas aand most ordered items? What categories were they in?

SELECT item_name, category, COUNT(order_details_id) AS num_purchases
FROM order_details od LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id 
GROUP BY item_name, category
ORDER BY num_purchases desc;


--3. What were the top 5 orders that spent the most money?
SELECT order_id, SUM(price) AS total_spend
FROM order_details od LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id 
WHERE mi.price IS NOT NULL
GROUP BY order_id 
ORDER BY total_spend desc
LIMIT 5;

--4. View the details pf the highest spend order. what insights can you gather from this. 
SELECT category, COUNT(item_id) AS num_items
FROM order_details od LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id 
WHERE order_id = 440
GROUP BY category


--5. View the details of the top 5 highest spend orders. What inisights can you gather from 
SELECT order_id, category, COUNT(item_id) AS num_items
FROM order_details od LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id 
WHERE order_id IN (440, 2075, 1957, 330, 2675)
GROUP BY order_id,category;
