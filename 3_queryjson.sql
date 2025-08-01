-- 6. Query JSONB with an index
SELECT product_data->>'name' AS product_name
FROM products
WHERE product_data @> '{"category": "Electronics"}';