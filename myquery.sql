
SELECT name 
FROM sqlite_master 
WHERE type='table';
-------------------

SELECT items.id, items.category
FROM items
WHERE items.category = "Widget";


SELECT orders.created_timestamp AS DATES,
COUNT(orders.created_timestamp) AS NUMBERS_OF_ROWS
FROM orders
GROUP BY dates;

SELECT l.item_id AS ID_ITEMS,
 l.price AS PRICES,
CASE 
 WHEN l.price < 25 THEN '$0-$24.99'
 WHEN l.price > 25 THEN '$25-$100'
 WHEN l.price >= 100 THEN 'RICH GUY'
 ELSE 'NOT VALID'
END AS PRICE_BUCKET
FROM line_items l;

SELECT u.id, o.orders
FROM users u
JOIN (
SELECT user_id, COUNT(*) AS ORDERS
FROM orders 
GROUP BY user_id) o
ON u.id = o.user_id;



SELECT u.id AS USER_id,
AVG(COALESCE(item_field_history, 0)) AS avg_items_ordered
FROM users u
JOIN orders o
ON u.id = o.user_id
JOIN item_field_history i
ON i.record_id = o.user_id
GROUP BY u.id;


SELECT * FROM item_field_history;