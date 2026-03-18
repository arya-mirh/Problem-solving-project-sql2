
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

SELECT l.item_id AS ID_ITEMS, l.price AS PRICES,
CASE 
 WHEN l.price < 25 THEN "$0-$24.99"
 WHEN l.price > 25 THEN "$25-$100"
ELSE "NOT VALID"
END AS PRICE_BUCKET
FROM line_items l;



