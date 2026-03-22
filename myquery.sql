
SELECT name 
FROM sqlite_master 
WHERE type='table';

SELECT * FROM items;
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

SELECT id ,
CAST(id AS BOOLEAN) AS CAST_BOOLEAN_IS_ID
FROM users;

SELECT 
    COALESCE(is_admin, FALSE) as updated_is_admin,
    COUNT(*) as user_count 
FROM users
GROUP BY 1;

SELECT 
"EVENT_NAME", 
COUNT(*) as rows,
COUNT(DISTINCT "USER_ID") AS USERS
FROM events
GROUP BY "EVENT_NAME";

SELECT * 
FROM events 
ORDER BY "SESSION_ID" ,EVENT_TIME;

SELECT event_name, COUNT(*) 
FROM events
GROUP BY event_name;

SELECT 
    id,
    changed_timestamp,
    CASE 
        WHEN changed_timestamp >= '2023-01-01 00:00:00'
         AND changed_timestamp <= '2026-01-31 23:59:59'
        THEN 'VALID'
        ELSE 'EMPTY'
    END AS SITUATION 
FROM item_field_history
WHERE id = 'f8907f49-457c-4b5b-8c1c-f57983d231c5';

SELECT id,
       changed_timestamp
FROM item_field_history
WHERE id = 'f8907f49-457c-4b5b-8c1c-f57983d231c5'
  AND changed_timestamp
BETWEEN '2023-01-01 00:00:00' AND '2026-01-31 23:59:59';

SELECT id,
       changed_timestamp
FROM item_field_history
WHERE id = 'f8907f49-457c-4b5b-8c1c-f57983d231c5'
  AND changed_timestamp
  >= '2023-01-01 00:00:00' AND 
  changed_timestamp <'2026-01-31 23:59:59';



WITH logged_in_view_events AS (
    SELECT 
        id,
        EVENT_TIME,
        EVENT_NAME,
        DATE(EVENT_TIME) AS event_date,
        user_id
    FROM events
    WHERE EVENT_NAME = 'view_time'
),

real_users AS (
    SELECT * 
    FROM users 
    WHERE email_address NOT LIKE '%@hypotherticalwidgetshop.com'
),

item_viewing_metric AS (
    SELECT 
        event_date, 
        COUNT(id) AS logged_in_item_view_events
    FROM logged_in_view_events
    JOIN real_users
        ON real_users.id = logged_in_view_events.user_id
    GROUP BY event_date
)

SELECT * 
FROM item_viewing_metric;




WITH logged_in_view_events AS (
    SELECT 
        id,
        DATE(EVENT_TIME) AS event_date,
        user_id
    FROM events
),

real_users AS (
    SELECT id 
    FROM users 
    WHERE email_address NOT LIKE '%@hypotherticalwidgetshop.com'
)

SELECT 
    event_date, 
    COUNT(*) AS logged_in_item_view_events
FROM logged_in_view_events e
JOIN real_users u
    ON CAST(u.id AS TEXT) = e.user_id
GROUP BY event_date;
--CTE
WITH real_users AS (
    SELECT *
    FROM users
    WHERE email_address NOT LIKE '%@test.com'
),
events_clean AS (
    SELECT 
        e.user_id,
        CAST(e.event_time AS DATE) AS event_date
    FROM events e
)
SELECT 
    event_date,
    COUNT(*) AS total_events
FROM events_clean ec
JOIN real_users ru
ON ec.user_id = ru.id
GROUP BY event_date
ORDER BY event_date;

--SUBQUERY

SELECT 
    event_date,
    COUNT(*) AS total_events
FROM (
    SELECT 
        e.user_id,
        CAST(e.event_time AS DATE) AS event_date
    FROM events e
) ec
JOIN (
    SELECT *
    FROM users
    WHERE email_address NOT LIKE '%@test.com'
) ru
ON ec.user_id = ru.id
GROUP BY event_date
ORDER BY event_date;

