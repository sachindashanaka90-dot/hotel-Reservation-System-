-- ============================================
-- OCEAN VIEW RESORT - ALL SQL QUERIES
-- Hotel Reservation Management System
-- Database: MySQL
-- ============================================

-- ============================================
-- 1. DATABASE SETUP
-- ============================================

-- Create database
CREATE DATABASE IF NOT EXISTS hotel_rs_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Use database
USE hotel_rs_db;

-- ============================================
-- 2. TABLE CREATION (schema.sql)
-- ============================================

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL,
    full_name VARCHAR(100) NOT NULL
);

-- Room types table
CREATE TABLE IF NOT EXISTS room_types (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    price_per_night DECIMAL(10,2) NOT NULL
);

-- Reservations table
CREATE TABLE IF NOT EXISTS reservations (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    reservation_no VARCHAR(20) NOT NULL UNIQUE,
    guest_name VARCHAR(100) NOT NULL,
    address VARCHAR(255) NOT NULL,
    contact_no VARCHAR(20) NOT NULL,
    room_type_id BIGINT NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    created_by BIGINT NOT NULL,
    FOREIGN KEY (room_type_id) REFERENCES room_types(id),
    FOREIGN KEY (created_by) REFERENCES users(id)
);

-- ============================================
-- 3. SEED DATA (Initial Data)
-- ============================================

-- Insert default admin user (password: admin123, hashed with SHA-256)
INSERT INTO users (username, password, role, full_name)
VALUES ('admin', 'SHA256_HASH_OF_admin123', 'ADMIN', 'System Admin')
ON DUPLICATE KEY UPDATE
    password=VALUES(password),
    role=VALUES(role),
    full_name=VALUES(full_name);

-- Insert default staff user (password: staff123, hashed with SHA-256)
INSERT INTO users (username, password, role, full_name)
VALUES ('staff', 'SHA256_HASH_OF_staff123', 'STAFF', 'Default Staff')
ON DUPLICATE KEY UPDATE
    password=VALUES(password),
    role=VALUES(role),
    full_name=VALUES(full_name);

-- Insert default room types
INSERT INTO room_types (name, price_per_night)
VALUES ('Standard', 9000.00)
ON DUPLICATE KEY UPDATE price_per_night=VALUES(price_per_night);

INSERT INTO room_types (name, price_per_night)
VALUES ('Deluxe', 14000.00)
ON DUPLICATE KEY UPDATE price_per_night=VALUES(price_per_night);

INSERT INTO room_types (name, price_per_night)
VALUES ('Suite', 22000.00)
ON DUPLICATE KEY UPDATE price_per_night=VALUES(price_per_night);

-- ============================================
-- 4. USER MANAGEMENT QUERIES
-- ============================================

-- Find user by username (for login)
SELECT id, username, password, role, full_name
FROM users
WHERE username = ?;

-- Register new staff member
INSERT INTO users (username, password, role, full_name)
VALUES (?, ?, 'STAFF', ?);

-- Check if username exists
SELECT COUNT(*)
FROM users
WHERE username = ?;

-- Get all staff members (for admin reports)
SELECT id, username, full_name, role
FROM users
WHERE role = 'STAFF'
ORDER BY full_name;

-- Get user by ID
SELECT id, username, role, full_name
FROM users
WHERE id = ?;

-- Update user password
UPDATE users
SET password = ?
WHERE id = ?;

-- Delete user (admin only)
DELETE FROM users
WHERE id = ? AND role = 'STAFF';

-- ============================================
-- 5. ROOM TYPE MANAGEMENT QUERIES
-- ============================================

-- Get all room types
SELECT id, name, price_per_night
FROM room_types
ORDER BY price_per_night;

-- Get room type by ID
SELECT id, name, price_per_night
FROM room_types
WHERE id = ?;

-- Get room type by name
SELECT id, name, price_per_night
FROM room_types
WHERE name = ?;

-- Add new room type (admin only)
INSERT INTO room_types (name, price_per_night)
VALUES (?, ?);

-- Update room type price (admin only)
UPDATE room_types
SET price_per_night = ?
WHERE id = ?;

-- Update room type (admin only)
UPDATE room_types
SET name = ?, price_per_night = ?
WHERE id = ?;

-- Delete room type (admin only)
DELETE FROM room_types
WHERE id = ?;

-- Check if room type name exists
SELECT COUNT(*)
FROM room_types
WHERE name = ? AND id != ?;

-- ============================================
-- 6. RESERVATION MANAGEMENT QUERIES
-- ============================================

-- Insert new reservation
INSERT INTO reservations
(reservation_no, guest_name, address, contact_no, room_type_id, check_in, check_out, created_by)
VALUES (?, ?, ?, ?, ?, ?, ?, ?);

-- Get all reservations with room type details
SELECT
    r.id,
    r.reservation_no,
    r.guest_name,
    r.address,
    r.contact_no,
    r.room_type_id,
    rt.name AS room_type_name,
    rt.price_per_night,
    r.check_in,
    r.check_out,
    r.created_by,
    u.full_name AS created_by_name
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
JOIN users u ON r.created_by = u.id
ORDER BY r.check_in DESC;

-- Get reservation by reservation number
SELECT
    r.id,
    r.reservation_no,
    r.guest_name,
    r.address,
    r.contact_no,
    r.room_type_id,
    rt.name AS room_type_name,
    rt.price_per_night,
    r.check_in,
    r.check_out,
    r.created_by,
    u.full_name AS created_by_name
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
JOIN users u ON r.created_by = u.id
WHERE r.reservation_no = ?;

-- Get reservation by ID
SELECT
    r.id,
    r.reservation_no,
    r.guest_name,
    r.address,
    r.contact_no,
    r.room_type_id,
    rt.name AS room_type_name,
    rt.price_per_night,
    r.check_in,
    r.check_out,
    r.created_by,
    u.full_name AS created_by_name
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
JOIN users u ON r.created_by = u.id
WHERE r.id = ?;

-- Update reservation (admin only)
UPDATE reservations
SET
    guest_name = ?,
    address = ?,
    contact_no = ?,
    room_type_id = ?,
    check_in = ?,
    check_out = ?
WHERE reservation_no = ?;

-- Delete reservation (admin only)
DELETE FROM reservations
WHERE reservation_no = ?;

-- Check if reservation number exists
SELECT COUNT(*)
FROM reservations
WHERE reservation_no = ?;

-- Check if reservation number exists (for update, exclude current)
SELECT COUNT(*)
FROM reservations
WHERE reservation_no = ? AND id != ?;

-- Get total reservation count
SELECT COUNT(*)
FROM reservations;

-- ============================================
-- 7. AVAILABILITY CHECKING QUERIES
-- ============================================

-- Check if room is available for date range (no overlapping bookings)
SELECT COUNT(*)
FROM reservations
WHERE room_type_id = ?
AND (
    (check_in <= ? AND check_out > ?) OR
    (check_in < ? AND check_out >= ?) OR
    (check_in >= ? AND check_out <= ?)
);

-- Get booked dates for a specific room type and year-month
SELECT DISTINCT check_in, check_out
FROM reservations
WHERE room_type_id = ?
AND YEAR(check_in) = ?
AND MONTH(check_in) = ?
ORDER BY check_in;

-- Alternative: Get all dates between check-in and check-out for calendar view
SELECT
    r.reservation_no,
    r.guest_name,
    r.check_in,
    r.check_out,
    rt.name AS room_type_name
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
WHERE r.room_type_id = ?
AND (
    (YEAR(r.check_in) = ? AND MONTH(r.check_in) = ?) OR
    (YEAR(r.check_out) = ? AND MONTH(r.check_out) = ?) OR
    (r.check_in <= ? AND r.check_out >= ?)
)
ORDER BY r.check_in;

-- ============================================
-- 8. BILLING QUERIES
-- ============================================

-- Get reservation details for billing
SELECT
    r.reservation_no,
    r.guest_name,
    r.address,
    r.contact_no,
    rt.name AS room_type_name,
    rt.price_per_night,
    r.check_in,
    r.check_out,
    DATEDIFF(r.check_out, r.check_in) AS nights,
    (rt.price_per_night * DATEDIFF(r.check_out, r.check_in)) AS subtotal
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
WHERE r.reservation_no = ?;

-- Calculate estimated revenue (all reservations)
SELECT
    SUM(rt.price_per_night * DATEDIFF(r.check_out, r.check_in)) AS total_revenue
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id;

-- Calculate revenue by room type
SELECT
    rt.name AS room_type,
    COUNT(r.id) AS booking_count,
    SUM(rt.price_per_night * DATEDIFF(r.check_out, r.check_in)) AS revenue
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
GROUP BY rt.id, rt.name
ORDER BY revenue DESC;

-- ============================================
-- 9. REPORTING QUERIES
-- ============================================

-- Get reservations by date range
SELECT
    r.reservation_no,
    r.guest_name,
    rt.name AS room_type_name,
    r.check_in,
    r.check_out,
    DATEDIFF(r.check_out, r.check_in) AS nights,
    rt.price_per_night,
    (rt.price_per_night * DATEDIFF(r.check_out, r.check_in)) AS total_cost
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
WHERE r.check_in BETWEEN ? AND ?
ORDER BY r.check_in;

-- Get current active reservations (checked in)
SELECT
    r.reservation_no,
    r.guest_name,
    rt.name AS room_type_name,
    r.check_in,
    r.check_out
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
WHERE CURDATE() BETWEEN r.check_in AND r.check_out
ORDER BY r.check_out;

-- Get upcoming reservations
SELECT
    r.reservation_no,
    r.guest_name,
    rt.name AS room_type_name,
    r.check_in,
    r.check_out
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
WHERE r.check_in > CURDATE()
ORDER BY r.check_in;

-- Get past reservations
SELECT
    r.reservation_no,
    r.guest_name,
    rt.name AS room_type_name,
    r.check_in,
    r.check_out
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
WHERE r.check_out < CURDATE()
ORDER BY r.check_out DESC;

-- Get reservations by staff member
SELECT
    r.reservation_no,
    r.guest_name,
    rt.name AS room_type_name,
    r.check_in,
    r.check_out,
    u.full_name AS created_by
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
JOIN users u ON r.created_by = u.id
WHERE r.created_by = ?
ORDER BY r.check_in DESC;

-- Get monthly booking statistics
SELECT
    YEAR(check_in) AS year,
    MONTH(check_in) AS month,
    COUNT(*) AS total_bookings,
    SUM(rt.price_per_night * DATEDIFF(r.check_out, r.check_in)) AS total_revenue
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
GROUP BY YEAR(check_in), MONTH(check_in)
ORDER BY year DESC, month DESC;

-- Get most popular room types
SELECT
    rt.name AS room_type,
    COUNT(r.id) AS booking_count,
    SUM(rt.price_per_night * DATEDIFF(r.check_out, r.check_in)) AS total_revenue
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
GROUP BY rt.id, rt.name
ORDER BY booking_count DESC;

-- Get average stay duration
SELECT
    AVG(DATEDIFF(check_out, check_in)) AS avg_nights
FROM reservations;

-- Get occupancy rate for a specific month
SELECT
    rt.name AS room_type,
    COUNT(r.id) AS bookings,
    SUM(DATEDIFF(r.check_out, r.check_in)) AS total_nights
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
WHERE YEAR(r.check_in) = ? AND MONTH(r.check_in) = ?
GROUP BY rt.id, rt.name;

-- ============================================
-- 10. SEARCH QUERIES
-- ============================================

-- Search reservations by guest name
SELECT
    r.reservation_no,
    r.guest_name,
    r.contact_no,
    rt.name AS room_type_name,
    r.check_in,
    r.check_out
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
WHERE r.guest_name LIKE CONCAT('%', ?, '%')
ORDER BY r.check_in DESC;

-- Search reservations by contact number
SELECT
    r.reservation_no,
    r.guest_name,
    r.contact_no,
    rt.name AS room_type_name,
    r.check_in,
    r.check_out
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
WHERE r.contact_no LIKE CONCAT('%', ?, '%')
ORDER BY r.check_in DESC;

-- Search reservations by reservation number
SELECT
    r.reservation_no,
    r.guest_name,
    r.contact_no,
    rt.name AS room_type_name,
    r.check_in,
    r.check_out
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
WHERE r.reservation_no LIKE CONCAT('%', ?, '%')
ORDER BY r.check_in DESC;

-- ============================================
-- 11. ADMIN DASHBOARD QUERIES
-- ============================================

-- Get dashboard summary statistics
SELECT
    (SELECT COUNT(*) FROM reservations) AS total_reservations,
    (SELECT COUNT(*) FROM users WHERE role = 'STAFF') AS total_staff,
    (SELECT COUNT(*) FROM room_types) AS total_room_types,
    (SELECT SUM(rt.price_per_night * DATEDIFF(r.check_out, r.check_in))
     FROM reservations r
     JOIN room_types rt ON r.room_type_id = rt.id) AS estimated_revenue;

-- Get recent reservations (last 10)
SELECT
    r.reservation_no,
    r.guest_name,
    rt.name AS room_type_name,
    r.check_in,
    r.check_out
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
ORDER BY r.id DESC
LIMIT 10;

-- ============================================
-- 12. UTILITY QUERIES
-- ============================================

-- Show all tables
SHOW TABLES;

-- Describe table structure
DESCRIBE users;
DESCRIBE room_types;
DESCRIBE reservations;

-- Count records in each table
SELECT 'users' AS table_name, COUNT(*) AS record_count FROM users
UNION ALL
SELECT 'room_types', COUNT(*) FROM room_types
UNION ALL
SELECT 'reservations', COUNT(*) FROM reservations;

-- Check database size
SELECT
    table_name AS 'Table',
    ROUND(((data_length + index_length) / 1024 / 1024), 2) AS 'Size (MB)'
FROM information_schema.TABLES
WHERE table_schema = 'hotel_rs_db'
ORDER BY (data_length + index_length) DESC;

-- ============================================
-- 13. BACKUP AND RESTORE
-- ============================================

-- Backup all data (run from command line)
-- mysqldump -u root -p hotel_rs_db > hotel_rs_db_backup.sql

-- Restore from backup (run from command line)
-- mysql -u root -p hotel_rs_db < hotel_rs_db_backup.sql

-- ============================================
-- 14. MAINTENANCE QUERIES
-- ============================================

-- Delete old reservations (checkout date > 1 year ago)
DELETE FROM reservations
WHERE check_out < DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

-- Reset auto-increment counters (use with caution)
-- ALTER TABLE users AUTO_INCREMENT = 1;
-- ALTER TABLE room_types AUTO_INCREMENT = 1;
-- ALTER TABLE reservations AUTO_INCREMENT = 1;

-- Optimize tables
OPTIMIZE TABLE users;
OPTIMIZE TABLE room_types;
OPTIMIZE TABLE reservations;

-- Check table integrity
CHECK TABLE users;
CHECK TABLE room_types;
CHECK TABLE reservations;

-- ============================================
-- 15. DROP TABLES (USE WITH EXTREME CAUTION)
-- ============================================

-- Drop all tables (will delete all data)
-- DROP TABLE IF EXISTS reservations;
-- DROP TABLE IF EXISTS room_types;
-- DROP TABLE IF EXISTS users;

-- Drop entire database (will delete everything)
-- DROP DATABASE IF EXISTS hotel_rs_db;

-- ============================================
-- END OF SQL QUERIES
-- ============================================

-- Note: Queries with ? are parameterized queries used in Java PreparedStatement
-- Replace ? with actual values when testing manually in MySQL console

