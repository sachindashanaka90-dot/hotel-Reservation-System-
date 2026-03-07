# Quick Deployment Fix - Run These Commands

## 1. First: Ensure MySQL is Running
```powershell
# Check if MySQL is running
Get-Service -Name "MySQL*" | Select-Object Name, Status

# Or for XAMPP users
Get-Process -Name "mysqld" -ErrorAction SilentlyContinue
```

## 2. Create MySQL Database (if not exists)
Run this in MySQL client or phpMyAdmin:
```sql
CREATE DATABASE IF NOT EXISTS hotel_rs_db;
```

Or use the provided script:
```powershell
# If using MySQL command line
mysql -u root -p < setup_database.sql
```

## 3. Clean Build in Project Directory
```powershell
# Navigate to project root
cd C:\Users\Asus\IdeaProjects\Hotel_R_S

# Remove target folder
Remove-Item -Recurse -Force .\target -ErrorAction SilentlyContinue
```

## 4. In IntelliJ IDEA

### Step A: Reload Maven
1. Open **Maven** panel (View → Tool Windows → Maven)
2. Click the **Reload** icon (🔄 circular arrows)
3. Wait for completion

### Step B: Rebuild
1. **Build → Rebuild Project**
2. Verify no errors in Build output

### Step C: Configure Tomcat
1. **Run → Edit Configurations**
2. Select your Tomcat configuration
3. **Deployment tab:**
   - Remove existing artifacts
   - Add: `Hotel_R_S:war exploded`
   - Context: `/Hotel_R_S` or `/`
4. Click **Apply** → **OK**

### Step D: Deploy
1. Click **Run** (green ▶️) or **Debug** (🪲)
2. Wait for "Server started" message

## 5. Verify Deployment

### Open Browser
```
http://localhost:8080/Hotel_R_S/
```

### Test Login
- Username: `admin`
- Password: `admin123`

## Expected Result
✅ Welcome page loads
✅ Can login successfully
✅ Dashboard displays reservation count and revenue

---

## If Still Getting Errors

### Check Tomcat Console for:
1. **SQL Syntax Error** → Already fixed (schema.sql updated)
2. **Connection Error** → Check MySQL is running and db.properties is correct
3. **Class Not Found** → Reload Maven dependencies
4. **404 Error** → Check deployment context path

### Get Detailed Error
Share the complete stack trace from:
- IntelliJ Console output (bottom panel)
- Or Tomcat logs folder: `<TOMCAT_HOME>/logs/catalina.out`

---

## Changes Made Today

1. ✅ **Fixed servlet API** - Changed from `jakarta.*` to `javax.*` (Tomcat 9 compatible)
2. ✅ **Fixed database schema** - Changed from H2 `IDENTITY` to MySQL `AUTO_INCREMENT`
3. ✅ **Updated pom.xml** - Correct servlet dependencies for Tomcat 9
4. ✅ **Updated all servlets** - All 13 web layer files now use `javax.servlet.*`

## Need More Help?

If deployment still fails:
1. Copy the **FULL error message** from console
2. Check which line number is mentioned
3. Share the specific error for targeted help

The most common issues are:
- Maven dependencies not reloaded → **Reload Maven!**
- MySQL not running → **Start MySQL service**
- Database not created → **Run setup_database.sql**
- Old cached classes → **Clean target folder & rebuild**

