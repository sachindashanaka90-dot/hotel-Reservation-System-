# MySQL Database Setup Guide for Hotel Reservation System

## Prerequisites
1. **Install MySQL Server** (if not already installed)
   - Download from: https://dev.mysql.com/downloads/mysql/
   - Or install XAMPP/WAMP which includes MySQL

2. **Start MySQL Service**
   - If using XAMPP: Start MySQL from XAMPP Control Panel
   - If using standalone MySQL: Start MySQL service from Windows Services

## Step-by-Step Setup Instructions

### Step 1: Connect to MySQL Database in IntelliJ IDEA

1. **Open Database Tool Window**
   - Go to: `View` → `Tool Windows` → `Database`
   - Or press `Ctrl + Shift + A` and search for "Database"

2. **Add MySQL Data Source**
   - Click the `+` icon in Database window
   - Select `Data Source` → `MySQL`

3. **Configure Connection**
   - **Host:** `localhost`
   - **Port:** `3306`
   - **User:** `root`
   - **Password:** (leave empty if you haven't set one, or enter your MySQL root password)
   - **Database:** Leave empty for now (we'll create it)
   - Click "Test Connection" - it should show "Download missing driver files" 
   - Click "Download" to install MySQL driver
   - Click "OK" to save

### Step 2: Run the SQL Script

1. **Open the Console SQL File**
   - The file is already open in your editor: `console.sql`
   - Or navigate to the Database window → Right-click your MySQL connection → `New` → `Query Console`

2. **Execute the SQL Commands**
   - **Option A (Recommended):** Run all at once
     - Select all SQL code (Ctrl+A)
     - Press `Ctrl+Enter` or click the green play button
   
   - **Option B:** Run step by step
     - Highlight each section and press `Ctrl+Enter`

### Step 3: Verify Database Creation

After running the script, you should see:
- ✅ Database `hotel_rs_db` created
- ✅ Tables: `users`, `room_types`, `reservations`
- ✅ 2 default users (admin and staff)
- ✅ 5 room types with prices
- ✅ 2 sample reservations

### Step 4: Update Your Password in db.properties (if needed)

If your MySQL root password is NOT empty, update this file:
```
src/main/resources/db.properties
```

Change the line:
```properties
db.password=
```

To (example):
```properties
db.password=your_mysql_password
```

### Step 5: Rebuild Your Project

In IntelliJ IDEA:
1. Go to `Build` → `Rebuild Project`
2. Wait for Maven to download MySQL connector
3. Restart Tomcat server if running

## Default Login Credentials

### Admin Account
- **Username:** `admin`
- **Password:** `admin123`
- **Access:** Full system access (view/add/update/delete reservations, manage room types, view staff, apply discounts)

### Staff Account
- **Username:** `staff`
- **Password:** `staff123`
- **Access:** Add reservations, view calendar, view own profile

## Default Room Types & Prices

| Room Type | Price per Night (LKR) |
|-----------|----------------------|
| Single Room | 5,000.00 |
| Double Room | 8,000.00 |
| Deluxe Room | 12,000.00 |
| Suite | 18,000.00 |
| Ocean View Suite | 25,000.00 |

## Troubleshooting

### Issue: "Cannot connect to database"
**Solution:**
1. Make sure MySQL service is running
2. Check if port 3306 is available
3. Verify username and password

### Issue: "Access denied for user 'root'@'localhost'"
**Solution:**
1. Check your MySQL root password
2. Update `db.properties` with correct password
3. Or create a new MySQL user with proper permissions

### Issue: "Communications link failure"
**Solution:**
1. Check if MySQL is running on port 3306
2. Try: `jdbc:mysql://127.0.0.1:3306/hotel_rs_db` instead of localhost

### Issue: "Database not found"
**Solution:**
Run the CREATE DATABASE command first:
```sql
CREATE DATABASE IF NOT EXISTS hotel_rs_db;
USE hotel_rs_db;
```

## MySQL Console Commands

Connect to MySQL via command line (Optional):
```bash
mysql -u root -p
```

Then run:
```sql
SHOW DATABASES;
USE hotel_rs_db;
SHOW TABLES;
SELECT * FROM users;
```

## Next Steps

1. ✅ Database is set up
2. ✅ Tables are created
3. ✅ Sample data is inserted
4. 🚀 Deploy your application to Tomcat
5. 🌐 Access: `http://localhost:8080/Hotel_R_S/`

---

**Need Help?** Check the console.sql file for the complete database script!

