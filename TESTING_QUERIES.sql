-- ============================================
-- QUICK TESTING QUERIES
-- Copy and paste these in MySQL console for testing
-- ============================================

-- 1. VERIFY DATABASE SETUP
USE hotel_rs_db;
SHOW TABLES;

-- 2. CHECK DEFAULT DATA
SELECT * FROM users;
SELECT * FROM room_types;
SELECT * FROM reservations;

-- 3. INSERT SAMPLE RESERVATION (for testing)
INSERT INTO reservations
(reservation_no, guest_name, address, contact_no, room_type_id, check_in, check_out, created_by)
VALUES
('RES001', 'John Doe', '123 Main St, Colombo', '0771234567', 1, '2024-03-15', '2024-03-18', 1);

INSERT INTO reservations
(reservation_no, guest_name, address, contact_no, room_type_id, check_in, check_out, created_by)
VALUES
('RES002', 'Jane Smith', '456 Park Ave, Galle', '0779876543', 2, '2024-03-20', '2024-03-25', 1);

INSERT INTO reservations
(reservation_no, guest_name, address, contact_no, room_type_id, check_in, check_out, created_by)
VALUES
('RES003', 'Bob Johnson', '789 Beach Rd, Galle', '0775554444', 3, '2024-03-10', '2024-03-12', 2);

-- 4. VIEW ALL RESERVATIONS WITH DETAILS
SELECT
    r.reservation_no,
    r.guest_name,
    r.contact_no,
    rt.name AS room_type,
    rt.price_per_night,
    r.check_in,
    r.check_out,
    DATEDIFF(r.check_out, r.check_in) AS nights,
    (rt.price_per_night * DATEDIFF(r.check_out, r.check_in)) AS total_cost,
    u.full_name AS booked_by
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
JOIN users u ON r.created_by = u.id
ORDER BY r.check_in DESC;

-- 5. CALCULATE TOTAL REVENUE
SELECT
    SUM(rt.price_per_night * DATEDIFF(r.check_out, r.check_in)) AS total_revenue
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id;

-- 6. CHECK ROOM AVAILABILITY FOR SPECIFIC DATES
-- Example: Check if room type 1 (Standard) is available from 2024-03-15 to 2024-03-18
SELECT COUNT(*) AS conflicts
FROM reservations
WHERE room_type_id = 1
AND (
    (check_in <= '2024-03-15' AND check_out > '2024-03-15') OR
    (check_in < '2024-03-18' AND check_out >= '2024-03-18') OR
    (check_in >= '2024-03-15' AND check_out <= '2024-03-18')
);
-- Result: 0 = Available, >0 = Not Available

-- 7. GET BOOKED DATES FOR MARCH 2024, ROOM TYPE 1
SELECT
    reservation_no,
    guest_name,
    check_in,
    check_out
FROM reservations
WHERE room_type_id = 1
AND (
    (YEAR(check_in) = 2024 AND MONTH(check_in) = 3) OR
    (YEAR(check_out) = 2024 AND MONTH(check_out) = 3)
)
ORDER BY check_in;

-- 8. GET DASHBOARD STATISTICS
SELECT
    (SELECT COUNT(*) FROM reservations) AS total_reservations,
    (SELECT COUNT(*) FROM users WHERE role = 'STAFF') AS total_staff,
    (SELECT COUNT(*) FROM room_types) AS total_room_types,
    (SELECT SUM(rt.price_per_night * DATEDIFF(r.check_out, r.check_in))
     FROM reservations r
     JOIN room_types rt ON r.room_type_id = rt.id) AS estimated_revenue;

-- 9. SEARCH RESERVATION BY GUEST NAME
SELECT
    r.reservation_no,
    r.guest_name,
    r.contact_no,
    rt.name AS room_type,
    r.check_in,
    r.check_out
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
WHERE r.guest_name LIKE '%John%'
ORDER BY r.check_in DESC;

-- 10. GET UPCOMING RESERVATIONS
SELECT
    r.reservation_no,
    r.guest_name,
    rt.name AS room_type,
    r.check_in,
    r.check_out
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
WHERE r.check_in > CURDATE()
ORDER BY r.check_in;

-- 11. GET CURRENTLY CHECKED-IN GUESTS
SELECT
    r.reservation_no,
    r.guest_name,
    rt.name AS room_type,
    r.check_in,
    r.check_out
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
WHERE CURDATE() BETWEEN r.check_in AND r.check_out
ORDER BY r.check_out;

-- 12. REVENUE BY ROOM TYPE
SELECT
    rt.name AS room_type,
    COUNT(r.id) AS bookings,
    SUM(rt.price_per_night * DATEDIFF(r.check_out, r.check_in)) AS revenue
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
GROUP BY rt.id, rt.name
ORDER BY revenue DESC;

-- 13. MONTHLY STATISTICS
SELECT
    YEAR(check_in) AS year,
    MONTH(check_in) AS month,
    COUNT(*) AS total_bookings,
    SUM(rt.price_per_night * DATEDIFF(r.check_out, r.check_in)) AS total_revenue
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
GROUP BY YEAR(check_in), MONTH(check_in)
ORDER BY year DESC, month DESC;

-- 14. UPDATE ROOM PRICE (Admin only)
UPDATE room_types
SET price_per_night = 10000.00
WHERE name = 'Standard';

-- 15. DELETE OLD RESERVATION
DELETE FROM reservations
WHERE reservation_no = 'RES001';

-- 16. ADD NEW ROOM TYPE
INSERT INTO room_types (name, price_per_night)
VALUES ('Presidential Suite', 35000.00);

-- 17. CLEAN UP TEST DATA (Use carefully!)
-- DELETE FROM reservations WHERE reservation_no IN ('RES001', 'RES002', 'RES003');

-- ============================================
-- VERIFICATION AFTER APPLICATION DEPLOYMENT
-- ============================================

-- Run these after deploying the application to verify it worked:

-- 1. Check if tables were created
USE hotel_rs_db;
SHOW TABLES;
-- Expected: users, room_types, reservations

-- 2. Verify default admin user exists
SELECT username, role, full_name FROM users WHERE username = 'admin';
-- Expected: 1 row with role = ADMIN

-- 3. Verify room types were seeded
SELECT * FROM room_types ORDER BY price_per_night;
-- Expected: 3 rows (Standard, Deluxe, Suite)

-- 4. Check reservation count (should be 0 initially)
SELECT COUNT(*) FROM reservations;
-- Expected: 0

-- ============================================
-- TROUBLESHOOTING QUERIES
-- ============================================

-- If application won't start, check:

-- 1. Can you connect to MySQL?
SELECT 'MySQL Connection OK' AS status;

-- 2. Does database exist?
SHOW DATABASES LIKE 'hotel_rs_db';

-- 3. Do tables exist?
USE hotel_rs_db;
SHOW TABLES;

-- 4. Are there any records?
SELECT 'users' AS tbl, COUNT(*) AS cnt FROM users
UNION ALL
SELECT 'room_types', COUNT(*) FROM room_types
UNION ALL
SELECT 'reservations', COUNT(*) FROM reservations;

-- 5. Check foreign key constraints
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'hotel_rs_db'
AND REFERENCED_TABLE_NAME IS NOT NULL;

-- ============================================
-- RESET DATABASE (Nuclear option)
-- ============================================

-- Use this ONLY if you want to start completely fresh:
/*
DROP DATABASE IF EXISTS hotel_rs_db;
CREATE DATABASE hotel_rs_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE hotel_rs_db;
-- Then run schema.sql from application or manually create tables
*/

-- ============================================
-- END OF TESTING QUERIES
-- ============================================

