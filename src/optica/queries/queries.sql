-- 1.List the total expenses of a client.

SELECT 
    c.id_customer,
    c.name_customer,
    COUNT(s.id_sale) AS total_purchases,
    SUM(g.price) AS total_expenses
FROM customer c
INNER JOIN sale s 
    ON c.id_customer = s.id_customer
INNER JOIN glasses g 
    ON s.id_glasses = g.id_glasses
WHERE c.id_customer = 2
GROUP BY c.id_customer, c.name_customer;


-- 2. List the different types of glasses that an employee has sold during a year.

SELECT
    g.id_glasses,
    b.name_brand,
    g.price
FROM sale s
INNER JOIN employee e 
    ON s.id_employee = e.id_employee
INNER JOIN glasses g 
    ON s.id_glasses = g.id_glasses
INNER JOIN brand b 
    ON g.id_brand = b.id_brand
WHERE e.id_employee = 1
  AND YEAR(s.sale_date) = 2026;


  -- 3. List the different suppliers that have provided glasses successfully sold by the optician.
SELECT
    p.id_provider,
    p.name_provider
FROM sale s
INNER JOIN glasses g 
    ON s.id_glasses = g.id_glasses
INNER JOIN brand b 
    ON g.id_brand = b.id_brand
INNER JOIN provider p 
    ON b.id_provider = p.id_provider;