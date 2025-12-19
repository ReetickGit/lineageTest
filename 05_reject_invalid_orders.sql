
INSERT INTO rejected_records (record_type, record_id, reason)
SELECT
    'ORDER',
    order_id,
    'Invalid order data'
FROM raw_orders
WHERE TRY_CAST(order_amount AS DECIMAL(10,2)) IS NULL
   OR TRY_CAST(order_date AS DATE) IS NULL;
