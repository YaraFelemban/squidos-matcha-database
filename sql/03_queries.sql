-- Business questions the database answers
USE squidos_matcha;

-- 1. Restock alert: ingredients at or below their reorder level, with who to call.
SELECT i.ingredient_name,
       i.quantity_available,
       i.reorder_level,
       CONCAT(s.first_name, ' ', s.last_name) AS supplier,
       s.contact_number
FROM ingredient i
JOIN supplier s ON s.supplier_id = i.supplier_id
WHERE i.quantity_available <= i.reorder_level
ORDER BY i.quantity_available / i.reorder_level;

-- 2. Best-selling products by units and revenue.
SELECT p.product_name,
       SUM(od.quantity) AS units_sold,
       SUM(od.subtotal) AS revenue
FROM order_details od
JOIN product p ON p.product_id = od.product_id
GROUP BY p.product_name
ORDER BY units_sold DESC, revenue DESC;

-- 3. Monthly sales trend, used to plan flavors and ingredient orders.
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,
       COUNT(*)            AS orders,
       SUM(o.total_amount) AS sales
FROM orders o
GROUP BY month
ORDER BY month;

-- 4. Sales by ordering channel.
SELECT delivery_method,
       COUNT(*)          AS orders,
       SUM(total_amount) AS sales
FROM orders
GROUP BY delivery_method
ORDER BY sales DESC;

-- 5. Ingredients needed to prepare all pending orders.
SELECT i.ingredient_name,
       SUM(od.quantity * pi.quantity_required) AS needed,
       i.quantity_available
FROM orders o
JOIN order_details od     ON od.order_id = o.order_id
JOIN product_ingredient pi ON pi.product_id = od.product_id
JOIN ingredient i          ON i.ingredient_id = pi.ingredient_id
WHERE o.order_status = 'Pending'
GROUP BY i.ingredient_name, i.quantity_available;

-- 6. Repeat customers.
SELECT CONCAT(c.first_name, ' ', c.last_name) AS customer,
       COUNT(o.order_id)   AS orders,
       SUM(o.total_amount) AS total_spent
FROM customer c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, customer
HAVING COUNT(o.order_id) > 1;

-- 7. Order status changes: mark an order delivered and take a product off the menu.
UPDATE orders  SET order_status = 'Delivered' WHERE order_id = 104;
UPDATE product SET availability = FALSE      WHERE product_id = 3;
