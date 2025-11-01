-- task 1: select employees
SELECT
    employee.id,
    employee.name,
    COALESCE(department.name, 'No Department') AS department_name
FROM
    employees employee
    LEFT JOIN departments department ON department.id = employee.department_id
ORDER BY
    employee.id;

--
-- task 2: employees with menagers
SELECT
    e.id,
    e.name,
    m.name
FROM
    employees e
    INNER JOIN employees m ON m.id = e.manager_id
ORDER BY
    e.id;

--
-- task 3: departments with not employees
SELECT
    d.id,
    d.name
FROM
    departments d
    LEFT JOIN employees e ON d.id = e.department_id
WHERE
    e.id IS NULL;

--
-- task 4: orders with emloyee and customer
SELECT
    o.id,
    COALESCE(e.name, 'No Employee') AS employee_name,
    COALESCE(c.name, 'No Customer') AS customer_name
FROM
    orders o
    LEFT JOIN employees e ON e.id = o.employee_id
    LEFT JOIN customers c ON c.id = o.customer_id
ORDER BY
    o.id;

--
-- tasl 5:
SELECT
    o.id,
    p.name,
    oi.quantity
FROM
    orders o
    LEFT JOIN order_items oi ON oi.order_id = o.id
    LEFT JOIN products p ON p.id = oi.product_id;

--
-- task 6: department orders
SELECT
    d.id AS department_id,
    e.id AS employee_id,
    o.id AS ordeer_id
FROM
    departments d
    LEFT JOIN employees e ON e.department_id = d.id
    LEFT JOIN orders o ON o.employee_id = e.id
ORDER BY
    d.id;

--
-- task 7: products new for costumer
SELECT
    c.id AS customer_id,
    p.id AS product_id
FROM
    customers c
    CROSS JOIN products p
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            orders o
            INNER JOIN order_items oi ON o.id = oi.order_id
        WHERE
            o.customer_id = c.id
            AND oi.product_id = p.id)
ORDER BY
    c.id,
    p.id;

--
-- task 8: products with no sales
SELECT
    p.id,
    p.name
FROM
    products p
    LEFT JOIN order_items oi ON oi.product_id = p.id
WHERE
    oi.id IS NULL;

--
-- task 9: total orders amount by manager employees
SELECT
    m.id AS manager_id,
    COALESCE(SUM(o.amount), 0) AS total_sales_amount
FROM
    employees m
    LEFT JOIN employees e ON e.manager_id = m.id
    LEFT JOIN orders o ON o.employee_id = e.id
GROUP BY
    m.id
ORDER BY
    m.id;

--
-- task 10: order count and amount
SELECT
    COUNT(o.id) AS orders_count,
    SUM(o.amount) AS orders_amount
FROM
    orders o;

--
-- task 11: avg and max salary
SELECT
    e.department_id,
    ROUND(AVG(e.salary), 2) AS avg_salary,
    MAX(e.salary) AS max_salary
FROM
    employees e
GROUP BY
    e.department_id
ORDER BY
    e.department_id;

--
-- task 12: order with total quantity of products and unique products
SELECT
    o.id AS order_id,
    SUM(oi.quantity) AS total_quantity,
    COUNT(DISTINCT oi.product_id) AS unique_products
FROM
    orders o
    JOIN order_items oi ON o.id = oi.order_id
GROUP BY
    o.id
ORDER BY
    o.id;

--
-- task 13: top 2 products
SELECT DISTINCT
    p.id,
    p.name,
    SUM(p.price * oi.quantity) AS total_sales
FROM
    products p
    INNER JOIN order_items oi ON oi.product_id = p.id
GROUP BY
    p.id,
    p.name
ORDER BY
    total_sales DESC
LIMIT 3;

--
-- task 14: customers with at leats one order
SELECT
    COUNT(DISTINCT c.id)
FROM
    customers c
    INNER JOIN orders o ON o.customer_id = c.id;

--
-- task 15: count employees by department, avg salary and total revenue
SELECT
    d.id,
    d.name,
    COUNT(e.id) AS employees_count,
    COALESCE(ROUND(AVG(e.salary), 2), 0) AS avg_salary,
    COALESCE(SUM(o.amount), 0) AS total_orders_amount
FROM
    departments d
    LEFT JOIN employees e ON e.department_id = d.id
    LEFT JOIN orders o ON o.employee_id = e.id
GROUP BY
    d.id,
    d.name
ORDER BY
    d.id;

--
-- task 16: clients with order sum above avg
SELECT
    c.id,
    c.name,
    COALESCE(SUM(o.amount), 0) AS total_orders_amount
FROM
    customers c
    LEFT JOIN orders o ON o.customer_id = c.id
GROUP BY
    c.id,
    c.name
HAVING
    COALESCE(SUM(o.amount), 0) > (
        SELECT
            AVG(amount)
        FROM
            orders)
ORDER BY
    c.id;

--
-- task 17: employees with full name
SELECT
    e.id,
    concat(e.name, concat(' ', e.last_name)) AS full_name
FROM
    employees e;

--
-- task 18: format order date
SELECT
    o.id,
    TO_CHAR(o.order_date, 'DD.MM.YYYY HH24:MI') AS order_date_formatted
FROM
    orders o;

--
-- task 19: order older then N days
CREATE FUNCTION get_orders_older_than_days (days_count int)
    RETURNS TABLE (
        id int,
        order_date date,
        amount numeric(10, 2),
        employee_id int,
        customer_id int
    )
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        o.id,
        o.order_date,
        o.amount,
        o.employee_id,
        o.customer_id
    FROM
        orders o
    WHERE
        o.order_date < CURRENT_DATE - (days_count || ' days')::interval
    ORDER BY
        o.order_date;
END;
$$
LANGUAGE plpgsql;

SELECT
    *
FROM
    get_orders_older_than_days (30);

--
-- task 20: salary with bonus
SELECT
    e.id,
    e.name,
    e.position,
    COALESCE(e.salary, 0) AS salary,
    CASE WHEN e.position = 'Менеджер по продажам' THEN
        ROUND(COALESCE(e.salary, 0) * 1.1, 2)
    ELSE
        COALESCE(e.salary, 0)
    END AS total
FROM
    employees e
ORDER BY
    e.id;

