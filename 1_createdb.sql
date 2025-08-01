-- \i C:\Users\Kellyn.Gorman\scripts\create_tables.sql
-- 1. Create a demo database 
--run in psql
psql -U postgres
CREATE DATABASE pg_demo;

-- Connect to the new database
\c pg_demo;

-- 2. Create a schema for isolation
CREATE SCHEMA demo;
SET search_path TO demo;
