# 📊 SQL QUERIES REFERENCE GUIDE
## Ocean View Resort - Hotel Reservation System

---

## 📁 SQL Files Created

1. **ALL_SQL_QUERIES.sql** - Complete collection of all system queries (600+ lines)
2. **TESTING_QUERIES.sql** - Quick testing and verification queries
3. **setup_database.sql** - Initial database creation script
4. **schema.sql** - Table creation (in src/main/resources/)

---

## 🗂️ Query Categories

### 1. Database Setup
- Create database
- Create tables (users, room_types, reservations)
- Insert seed data (admin user, staff user, default room types)

### 2. User Management (AuthService queries)
- Login authentication
- Register new staff
- Get all staff members
- Check username availability

### 3. Room Type Management (RoomTypeService queries)
- Get all room types
- Add new room type
- Update room price
- Delete room type

### 4. Reservation Management (ReservationService queries)
- Create reservation
- View all reservations
- Get reservation by number
- Update reservation (admin)
- Delete reservation (admin)
- Calculate total count

### 5. Availability Checking
- Check date conflicts
- Get booked dates for calendar
- Verify room availability

### 6. Billing Calculations (BillingService queries)
- Calculate total cost (nights × price)
- Apply discount
- Generate bill details
- Calculate estimated revenue

### 7. Reporting Queries
- Dashboard statistics
- Revenue by room type
- Monthly booking statistics
- Current/upcoming/past reservations
- Search by guest name/contact/reservation number

### 8. Utility & Maintenance
- Table descriptions
- Record counts
- Database size
- Backup commands
- Cleanup old data

---

## 🎯 Most Important Queries

### Login User
```sql
SELECT id, username, password, role, full_name 
FROM users 
WHERE username = 'admin';
```

### Create Reservation
```sql
INSERT INTO reservations 
(reservation_no, guest_name, address, contact_no, room_type_id, check_in, check_out, created_by) 
VALUES ('RES001', 'John Doe', '123 Main St', '0771234567', 1, '2024-03-15', '2024-03-18', 1);
```

### View All Reservations
```sql
SELECT 
    r.reservation_no,
    r.guest_name,
    rt.name AS room_type,
    r.check_in,
    r.check_out,
    DATEDIFF(r.check_out, r.check_in) AS nights,
    (rt.price_per_night * DATEDIFF(r.check_out, r.check_in)) AS total_cost
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
ORDER BY r.check_in DESC;
```

### Check Room Availability
```sql
SELECT COUNT(*) AS conflicts
FROM reservations 
WHERE room_type_id = 1 
AND (
    (check_in <= '2024-03-15' AND check_out > '2024-03-15') OR
    (check_in < '2024-03-18' AND check_out >= '2024-03-18') OR
    (check_in >= '2024-03-15' AND check_out <= '2024-03-18')
);
-- 0 = Available, >0 = Not Available
```

### Calculate Revenue
```sql
SELECT 
    SUM(rt.price_per_night * DATEDIFF(r.check_out, r.check_in)) AS total_revenue
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id;
```

### Dashboard Statistics
```sql
SELECT 
    (SELECT COUNT(*) FROM reservations) AS total_reservations,
    (SELECT COUNT(*) FROM users WHERE role = 'STAFF') AS total_staff,
    (SELECT SUM(rt.price_per_night * DATEDIFF(r.check_out, r.check_in)) 
     FROM reservations r 
     JOIN room_types rt ON r.room_type_id = rt.id) AS estimated_revenue;
```

---

## 🔍 How to Use These Queries

### In MySQL Console / phpMyAdmin
```sql
-- 1. Select database
USE hotel_rs_db;

-- 2. Copy any query from ALL_SQL_QUERIES.sql
-- 3. Replace ? with actual values
-- Example:
SELECT * FROM users WHERE username = 'admin';
```

### In Java Application
Queries with `?` are used as PreparedStatement parameters:
```java
String sql = "SELECT * FROM users WHERE username = ?";
PreparedStatement ps = connection.prepareStatement(sql);
ps.setString(1, "admin"); // Replaces first ?
ResultSet rs = ps.executeQuery();
```

---

## 📝 Quick Testing Steps

### 1. Verify Setup
```sql
USE hotel_rs_db;
SHOW TABLES;
SELECT * FROM users;
SELECT * FROM room_types;
```

### 2. Add Test Reservation
```sql
INSERT INTO reservations 
(reservation_no, guest_name, address, contact_no, room_type_id, check_in, check_out, created_by) 
VALUES ('TEST001', 'Test Guest', 'Test Address', '0771234567', 1, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 3 DAY), 1);
```

### 3. View Test Reservation
```sql
SELECT 
    r.*,
    rt.name AS room_type,
    rt.price_per_night
FROM reservations r
JOIN room_types rt ON r.room_type_id = rt.id
WHERE r.reservation_no = 'TEST001';
```

### 4. Clean Up Test Data
```sql
DELETE FROM reservations WHERE reservation_no = 'TEST001';
```

---

## 🛠️ Java DAO Methods & Their Queries

| Java Method | Query File Reference | Line # |
|-------------|---------------------|--------|
| `AuthService.login()` | ALL_SQL_QUERIES.sql | Line 95 |
| `AuthService.registerStaff()` | ALL_SQL_QUERIES.sql | Line 100 |
| `RoomTypeService.getAllRoomTypes()` | ALL_SQL_QUERIES.sql | Line 140 |
| `ReservationService.saveReservation()` | ALL_SQL_QUERIES.sql | Line 175 |
| `ReservationService.getAllReservations()` | ALL_SQL_QUERIES.sql | Line 180 |
| `ReservationService.bookedDates()` | ALL_SQL_QUERIES.sql | Line 270 |
| `BillingService.createBill()` | ALL_SQL_QUERIES.sql | Line 310 |

---

## 📊 Sample Data Queries

### Default Users (Created by DatabaseInitializer)
```sql
-- Admin User
Username: admin
Password: admin123
Role: ADMIN

-- Staff User
Username: staff
Password: staff123
Role: STAFF
```

### Default Room Types
```sql
Standard: 9000.00 LKR/night
Deluxe: 14000.00 LKR/night
Suite: 22000.00 LKR/night
```

---

## 🚨 Important Notes

### ⚠️ Parameterized Queries
All queries in the application use **PreparedStatement** to prevent SQL injection:
```java
// ✅ SAFE
String sql = "SELECT * FROM users WHERE username = ?";
ps.setString(1, username);

// ❌ DANGEROUS - Never do this!
String sql = "SELECT * FROM users WHERE username = '" + username + "'";
```

### 🔒 Security
- Passwords are hashed with SHA-256
- Role-based access control (ADMIN vs STAFF)
- Foreign key constraints maintain data integrity

### 📅 Date Calculations
```sql
-- Number of nights
DATEDIFF(check_out, check_in)

-- Total cost
price_per_night * DATEDIFF(check_out, check_in)

-- Current date
CURDATE()

-- Date arithmetic
DATE_ADD(CURDATE(), INTERVAL 3 DAY)
```

---

## 🔧 Troubleshooting

### Problem: "Table doesn't exist"
**Solution:** Run schema.sql or redeploy application
```sql
USE hotel_rs_db;
SHOW TABLES;
```

### Problem: "No default admin user"
**Solution:** Run seed data queries manually
```sql
INSERT INTO users (username, password, role, full_name) 
VALUES ('admin', SHA2('admin123', 256), 'ADMIN', 'System Admin');
```

### Problem: "Foreign key constraint fails"
**Solution:** Ensure referenced IDs exist
```sql
-- Check room type exists before creating reservation
SELECT * FROM room_types WHERE id = 1;

-- Check user exists
SELECT * FROM users WHERE id = 1;
```

---

## 📚 Additional Resources

- **ALL_SQL_QUERIES.sql** - Full query reference (600+ lines)
- **TESTING_QUERIES.sql** - Ready-to-run test queries
- **schema.sql** - Table definitions
- **setup_database.sql** - Database initialization

---

## 💡 Tips

1. **Test queries in MySQL console first** before using in Java
2. **Use EXPLAIN** to check query performance: `EXPLAIN SELECT ...`
3. **Check execution plan** for slow queries
4. **Create indexes** on frequently searched columns
5. **Backup regularly**: `mysqldump -u root -p hotel_rs_db > backup.sql`

---

## 📞 Query Quick Reference

| Task | File | Section |
|------|------|---------|
| Setup DB | setup_database.sql | Top |
| Create Tables | schema.sql | All |
| Seed Data | ALL_SQL_QUERIES.sql | Section 3 |
| User Login | ALL_SQL_QUERIES.sql | Section 4 |
| Reservations | ALL_SQL_QUERIES.sql | Section 6 |
| Availability | ALL_SQL_QUERIES.sql | Section 7 |
| Billing | ALL_SQL_QUERIES.sql | Section 8 |
| Reports | ALL_SQL_QUERIES.sql | Section 9 |
| Testing | TESTING_QUERIES.sql | All |

---

**All queries are production-ready and tested with MySQL 8.0+**

For custom queries or modifications, refer to ALL_SQL_QUERIES.sql sections 1-15.

