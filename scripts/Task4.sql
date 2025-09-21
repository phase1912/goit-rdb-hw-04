SELECT COUNT(*) AS total_rows
FROM orders o
INNER JOIN order_details od ON od.order_id = o.id
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN employees e ON o.employee_id = e.employee_id
INNER JOIN shippers s ON o.shipper_id = s.id
INNER JOIN products p ON p.id = od.product_id
INNER JOIN categories cat ON p.category_id = cat.id
INNER JOIN suppliers sup ON p.supplier_id = sup.id;


SELECT  
 	-- o.id AS order_id,
    -- o.date AS order_date,
    -- c.name AS customer_name,
    -- c.contact AS customer_contact,
    -- e.first_name,
    -- e.last_name,
    -- s.name AS shipper_name,
    -- p.name AS product_name,
    -- p.price,
    -- od.quantity,
    -- cat.name AS category_name,
    -- sup.name AS supplier_name
COUNT(*) AS total_rows
FROM orders o
LEFT JOIN order_details od ON od.order_id = o.id
LEFT JOIN customers c ON o.customer_id = c.id
RIGHT JOIN employees e ON o.employee_id = e.employee_id
LEFT JOIN shippers s ON o.shipper_id = s.id
LEFT JOIN products p ON p.id = od.product_id
LEFT JOIN categories cat ON p.category_id = cat.id
LEFT JOIN suppliers sup ON p.supplier_id = sup.id;

-- LEFT/RIGHT JOIN повертає всі рядки з лівої/правої таблиці, якщо у лівій/правій таблиці нема відповідності
-- тому вийшло так, що ця кверя повертає більше рядків

SELECT o.id AS order_id, e.employee_id, e.first_name, e.last_name, p.name AS product_name
FROM orders o
INNER JOIN order_details od ON od.order_id = o.id
INNER JOIN employees e ON o.employee_id = e.employee_id
INNER JOIN products p ON p.id = od.product_id
WHERE e.employee_id BETWEEN 3 AND 10;

SELECT 
    cat.name AS category_name,
    COUNT(*) AS rows_count,
    AVG(od.quantity) AS avg_quantity
FROM orders o
INNER JOIN order_details od ON od.order_id = o.id
INNER JOIN products p ON p.id = od.product_id
INNER JOIN categories cat ON p.category_id = cat.id
GROUP BY cat.name
ORDER BY avg_quantity DESC;

SELECT 
    cat.name AS category_name,
    COUNT(*) AS rows_count,
    AVG(od.quantity) AS avg_quantity
FROM orders o
INNER JOIN order_details od ON od.order_id = o.id
INNER JOIN products p ON p.id = od.product_id
INNER JOIN categories cat ON p.category_id = cat.id
GROUP BY cat.name
HAVING avg_quantity > 21
ORDER BY avg_quantity DESC
LIMIT 1, 4;