-- 1. List how many "drinks" products have been sold in a given location.
SELECT 
    c.city,
    SUM(od.quantity) AS total_drinks
FROM order_detail od
INNER JOIN product p
    ON od.id_product = p.id_product
INNER JOIN customer_order co
    ON od.id_order = co.id_order
INNER JOIN customer c
    ON co.id_customer = c.id_customer
WHERE p.type_product = 'drink'
  AND c.city = 'Barcelona'
GROUP BY c.city;


-- 2. List how many orders a particular employee has placed.
SELECT 
    e.id_employee,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    COUNT(co.id_order) AS total_orders
FROM employee e
INNER JOIN customer_order co
    ON e.id_employee = co.id_delivery_driver
WHERE e.id_employee = 2
GROUP BY e.id_employee, e.first_name, e.last_name;