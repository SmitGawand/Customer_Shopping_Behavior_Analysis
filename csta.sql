-- 🧾 1. Retrieve all customer shopping records for general overview
SELECT *
FROM customer_shopping_behavior_cleaned;



-- 👩‍🦰🧑‍🦱 2. Find the total purchase amount grouped by gender, ordered from highest to lowest
SELECT GENDER, SUM(PURCHASE_AMOUNT) AS TOTAL_PURCHASE
FROM customer_shopping_behavior_cleaned   
GROUP BY GENDER
ORDER BY TOTAL_PURCHASE DESC;



-- 💸 3. Identify customers who applied a discount AND spent more than the average purchase amount
SELECT customer_id, purchase_amount
FROM customer_shopping_behavior_cleaned
WHERE discount_applied = 'Yes' 
  AND purchase_amount >= (SELECT AVG(purchase_amount) FROM customer_shopping_behavior_cleaned);



-- ⭐ 4. Find the top 5 items with the highest average review rating
SELECT TOP 5 item_purchased, ROUND(AVG(review_rating),2) AS AVERAGE_RATING
FROM customer_shopping_behavior_cleaned
GROUP BY item_purchased
ORDER BY AVERAGE_RATING DESC;



-- 🚚 5. Compare the average purchase amount between Standard and Express shipping types
SELECT shipping_type, AVG(purchase_amount) AS AVERAGE_PURCHASE_AMOUNT
FROM customer_shopping_behavior_cleaned
WHERE shipping_type IN ('Standard', 'Express')
GROUP BY shipping_type;



-- 🔁 6. Analyze customer subscription behavior by total and average purchase amount
SELECT subscription_status, 
       COUNT(customer_id) AS NUMBER_OF_CUSTOMERS, 
       AVG(purchase_amount) AS AVERAGE_PURCHASE_AMOUNT, 
       SUM(purchase_amount) AS TOTAL_PURCHASE_AMOUNT
FROM customer_shopping_behavior_cleaned
GROUP BY subscription_status
ORDER BY TOTAL_PURCHASE_AMOUNT, AVERAGE_PURCHASE_AMOUNT DESC;



-- 🎁 7. Find the top 5 highest purchase amounts for customers who used a discount
SELECT TOP 5 item_purchased, purchase_amount
FROM customer_shopping_behavior_cleaned
WHERE discount_applied = 'YES'
ORDER BY purchase_amount DESC;



-- 👥 8. Categorize customers into segments (New, Returning, Loyal) based on previous purchases
WITH customer_type AS (
    SELECT customer_id, previous_purchases,
           CASE 
               WHEN previous_purchases = 1 THEN 'New'
               WHEN previous_purchases BETWEEN 2 AND 10 THEN 'Returning'
               ELSE 'Loyal'
           END AS customer_segment
    FROM customer_shopping_behavior_cleaned
)
SELECT customer_segment, COUNT(*) AS "Number of Customers"
FROM customer_type 
GROUP BY customer_segment;



-- 🛒 9. Identify the top 3 most purchased items per category
WITH item_counts AS (
    SELECT category,
           item_purchased,
           COUNT(customer_id) AS total_orders,
           ROW_NUMBER() OVER (PARTITION BY category ORDER BY COUNT(customer_id) DESC) AS item_rank
    FROM customer_shopping_behavior_cleaned
    GROUP BY category, item_purchased
)
SELECT item_rank, category, item_purchased, total_orders
FROM item_counts
WHERE item_rank <= 3;



-- 🔄 10. Count repeat buyers (more than 5 previous purchases) grouped by subscription status
SELECT subscription_status,
       COUNT(customer_id) AS repeat_buyers
FROM customer_shopping_behavior_cleaned
WHERE previous_purchases > 5
GROUP BY subscription_status;



-- 💰 11. Analyze total revenue contribution by each age group
SELECT age_group,
       SUM(purchase_amount) AS total_revenue
FROM customer_shopping_behavior_cleaned
GROUP BY age_group
ORDER BY total_revenue DESC;


