CREATE TABLE sales (
    id serial PRIMARY KEY,
    region varchar(20),
    amount bigint,
    sale_date date
);

INSERT INTO sales (region, amount, sale_date)
    VALUES ('North', 1000, '2024-01-01'),
    ('South', 700, '2024-01-02'),
    ('North', 500, '2024-01-03'),
    ('West', NULL, '2024-01-04'),
    ('South', 900, '2024-01-05'),
    ('North', 1500, '2024-01-06');

-- sum of sales by region
SELECT
    COALESCE(SUM(amount), 0),
    region
FROM
    sales
GROUP BY
    region;

-- avg of sales by region
SELECT
    ROUND(AVG(amount), 2),
    region
FROM
    sales
GROUP BY
    region
HAVING
    COUNT(id) > 1;

-- region with max sales
SELECT
    COALESCE(SUM(amount), 0) AS sum,
    region
FROM
    sales
GROUP BY
    region
ORDER BY
    sum DESC
LIMIT 1;

-- total sales and non-zero sales
SELECT
    SUM(amount),
    (
        SELECT
            COUNT(id)
        FROM
            sales
        WHERE
            amount > 0) AS sales_count
FROM
    sales;

-- region with greater then avg sales
SELECT
    total_sales,
    region
FROM (
    SELECT
        SUM(amount) AS total_sales,
        region
    FROM
        sales
    GROUP BY
        region) AS s
WHERE
    total_sales > (
        SELECT
            AVG(amount)
        FROM
            sales);

