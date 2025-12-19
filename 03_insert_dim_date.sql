
INSERT INTO dim_date (full_date, year, month, day)
SELECT DISTINCT
    CAST(order_date AS DATE),
    YEAR(CAST(order_date AS DATE)),
    MONTH(CAST(order_date AS DATE)),
    DAY(CAST(order_date AS DATE))
FROM raw_orders
WHERE TRY_CAST(order_date AS DATE) IS NOT NULL;
