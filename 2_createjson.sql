-- 3. Create a table using JSONB
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_data JSONB NOT NULL
);

-- 4. Insert JSONB data
INSERT INTO products (product_data) VALUES
('{"name": "Laptop", "category": "Electronics", "specs": {"cpu": "i7", "ram": "16GB"}}'),
('{"name": "Desk", "category": "Furniture", "specs": {"material": "wood", "color": "brown"}}');

-- 5. Create a GIN index on JSONB for fast queries
CREATE INDEX idx_products_data ON products USING GIN (product_data);
