-- task 1
SELECT
    e.id,
    e.name,
    e.salary,
    ROUND(AVG(es.salary), 2) AS department_avg_salary
FROM
    employees e
    LEFT JOIN departments d ON d.id = e.department_id
    LEFT JOIN employees es ON es.department_id = d.id
GROUP BY
    e.id,
    e.name,
    e.salary
HAVING
    e.salary > avg(es.salary)
ORDER BY
    e.id;

--
-- task 2: products with price above avg
SELECT
    id,
    name,
    price
FROM
    products
WHERE
    price > (
        SELECT
            AVG(price)
        FROM
            products)
ORDER BY
    id;

--
-- task 3: department with at least one employee with salary > 10000
SELECT DISTINCT
    d.id,
    d.name
FROM
    departments d
    INNER JOIN employees e ON e.department_id = d.id
        AND e.salary > 10000
    ORDER BY
        d.id;

--
-- task 4: most ordered products
SELECT
    p.id,
    p.name,
    p.price,
    COUNT(p.id) AS order_count
FROM
    products p
    JOIN order_items oi ON p.id = oi.product_id
GROUP BY
    p.id,
    p.name,
    p.price
ORDER BY
    order_count DESC;

--
-- task 5: order count for customer
SELECT
    c.id,
    c.name,
    COUNT(o.id) AS order_count
FROM
    customers c
    LEFT JOIN orders o ON o.customer_id = c.id
GROUP BY
    c.id,
    c.name
ORDER BY
    c.id;

--
-- task 6: top 3 departments by avg salary
SELECT
    d.id,
    d.name,
    COALESCE(ROUND(AVG(e.salary), 2), 0) AS avg_salary
FROM
    departments d
    LEFT JOIN employees e ON e.department_id = d.id
GROUP BY
    d.id,
    d.name
ORDER BY
    avg_salary DESC
LIMIT 3;

--
-- task 7: customers with no orders
SELECT
    c.id,
    c.name
FROM
    customers c
    LEFT JOIN orders o ON o.customer_id = c.id
WHERE
    o.id IS NULL;

--
-- task 8: employees with salary higher then any manager
SELECT
    *
FROM
    employees e
WHERE
    manager_id IS NOT NULL
    AND salary > (
        SELECT
            MAX(m.salary)
        FROM
            employees m
        WHERE
            m.manager_id IS NULL);

--
-- task 9: department with min salary > 5000
SELECT
    d.id,
    d.name,
    MIN(e.salary) AS min_salary
FROM
    departments d
    INNER JOIN employees e ON e.department_id = d.id
GROUP BY
    d.id,
    d.name
HAVING
    MIN(e.salary) > 5000
ORDER BY
    d.id;

