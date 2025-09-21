SELECT 
    o.id AS order_id,
    o.date AS order_date,
    c.name AS customer_name,
    c.contact AS customer_contact,
    e.first_name,
    e.last_name,
    s.name AS shipper_name,
    p.name AS product_name,
    p.price,
    od.quantity,
    cat.name AS category_name,
    sup.name AS supplier_name
FROM orders o
INNER JOIN order_details od ON od.order_id = o.id
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN employees e ON o.employee_id = e.employee_id
INNER JOIN shippers s ON o.shipper_id = s.id
INNER JOIN products p ON p.id = od.product_id
INNER JOIN categories cat ON p.category_id = cat.id
INNER JOIN suppliers sup ON p.supplier_id = sup.id;