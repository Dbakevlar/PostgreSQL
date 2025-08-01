-- 10. Query for similar names
SELECT name, similarity(name, 'Jonathan') AS sim
FROM customers_txt
WHERE name % 'Jonathan'
ORDER BY sim DESC;
