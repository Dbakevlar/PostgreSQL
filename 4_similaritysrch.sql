-- 7. Install and use an extension (pg_trgm for similarity search)
CREATE EXTENSION IF NOT EXISTS pg_trgm;

-- 8. Create a table for testing similarity
CREATE TABLE customers_txt (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL
);

INSERT INTO customers_txt (name) VALUES
('Johnathan'),
('Jonathon'),
('Johnny'),
('Joan'),
('Johnson');

-- 9. Create a GIN index with pg_trgm
CREATE INDEX idx_customerstxt_name_trgm ON customers_txt USING gin (name gin_trgm_ops);
