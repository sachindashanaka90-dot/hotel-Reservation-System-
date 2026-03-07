-- Ocean View Resort - MySQL Database Setup Script
-- Run this before deploying the application

-- 1. Create the database
CREATE DATABASE IF NOT EXISTS hotel_rs_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- 2. Use the database
USE hotel_rs_db;

-- 3. Verify database is selected
SELECT DATABASE();

-- 4. Show all tables (should be empty before first deployment)
SHOW TABLES;

-- Note: The application will automatically create tables on first deployment
-- using the schema.sql file and will insert default data:
--
-- Default Admin User:
--   Username: admin
--   Password: admin123
--   Role: ADMIN
--
-- Default Staff User:
--   Username: staff
--   Password: staff123
--   Role: STAFF
--
-- Default Room Types:
--   - Standard: 9000.00 per night
--   - Deluxe: 14000.00 per night
--   - Suite: 22000.00 per night

-- ============================
-- OPTIONAL: Manual Verification Queries
-- (Run these AFTER first deployment)
-- ============================

-- Check if tables were created
-- SHOW TABLES;

-- Check users
-- SELECT id, username, role, full_name FROM users;

-- Check room types
-- SELECT * FROM room_types;

-- Check reservations (will be empty initially)
-- SELECT * FROM reservations;

-- ============================
-- TROUBLESHOOTING
-- ============================

-- If you need to start fresh, uncomment and run:
-- DROP DATABASE hotel_rs_db;
-- Then re-run this entire script

-- If you need to reset only the tables (keeps database):
-- USE hotel_rs_db;
-- DROP TABLE IF EXISTS reservations;
-- DROP TABLE IF EXISTS room_types;
-- DROP TABLE IF EXISTS users;
-- Then redeploy the application

