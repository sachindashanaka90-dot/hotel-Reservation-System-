# Deployment Error Resolution Checklist

## Issue Fixed: SQL Syntax Error
✅ **Changed `schema.sql` from H2 syntax to MySQL syntax**
- Changed: `id IDENTITY PRIMARY KEY` 
- To: `id BIGINT AUTO_INCREMENT PRIMARY KEY`

## Pre-Deployment Steps

### 1. Create MySQL Database
Open MySQL command line or phpMyAdmin and run:
```sql
CREATE DATABASE IF NOT EXISTS hotel_rs_db 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;
```

### 2. Verify db.properties
File: `src/main/resources/db.properties`
```properties
db.url=jdbc:mysql://localhost:3306/hotel_rs_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
db.username=root
db.password=
```
**Update `db.password` if your MySQL root has a password!**

### 3. Ensure MySQL is Running
```powershell
# Check MySQL service status
Get-Service -Name "MySQL*"

# Or if using XAMPP
Get-Process -Name "mysqld" -ErrorAction SilentlyContinue
```

### 4. Test MySQL Connection
```powershell
# Test with mysql client
mysql -u root -p -e "SHOW DATABASES;"
```

## IntelliJ Deployment Steps

### Step 1: Clean Build
```powershell
# In project root
Remove-Item -Recurse -Force .\target -ErrorAction SilentlyContinue
```

### Step 2: Maven Reload (CRITICAL)
1. **Maven panel** → Click **Reload All Maven Projects** (🔄)
2. Wait for dependency indexing to complete
3. Check that `javax.servlet-api 4.0.1` is loaded (not jakarta)

### Step 3: Rebuild Project
- **Build → Rebuild Project**
- Ensure no compilation errors

### Step 4: Configure Tomcat Run Configuration
1. **Run → Edit Configurations**
2. Select your **Tomcat configuration**
3. **Deployment tab:**
   - Remove existing artifact
   - Click **+** → **Artifact** → Select `Hotel_R_S:war exploded`
   - Application context: `/Hotel_R_S` or `/`

4. **Server tab:**
   - HTTP port: `8080` (or your preferred port)
   - Check: **On 'Update' action: Update classes and resources**
   - Check: **On frame deactivation: Update classes and resources**

5. **Startup/Connection tab:**
   - Startup script: `<TOMCAT_HOME>/bin/startup.bat`
   - Shutdown script: `<TOMCAT_HOME>/bin/shutdown.bat`

### Step 5: Clean Tomcat Work Directory
If using external Tomcat installation:
```powershell
# Replace with your actual Tomcat path
$TOMCAT_HOME = "C:\apache-tomcat-9.0.xx"

Remove-Item -Recurse -Force "$TOMCAT_HOME\work\Catalina" -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force "$TOMCAT_HOME\temp\*" -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force "$TOMCAT_HOME\webapps\Hotel_R_S*" -ErrorAction SilentlyContinue
```

### Step 6: Deploy and Run
1. **Run → Run 'Tomcat'** (or click green ▶️ button)
2. Watch the console for:
   - ✅ MySQL connection success
   - ✅ Database tables created
   - ✅ Default admin user created
   - ✅ Application deployed successfully
   - ✅ Server started

## Common Deployment Errors & Solutions

### Error: "Cannot load JDBC driver class 'com.mysql.cj.jdbc.Driver'"
**Solution:** Check `pom.xml` has:
```xml
<dependency>
  <groupId>com.mysql</groupId>
  <artifactId>mysql-connector-j</artifactId>
  <version>8.0.33</version>
</dependency>
```
Then reload Maven dependencies.

### Error: "Access denied for user 'root'@'localhost'"
**Solution:** Update `db.properties` with correct MySQL password:
```properties
db.password=your_mysql_root_password
```

### Error: "Unknown database 'hotel_rs_db'"
**Solution:** Create the database first:
```sql
CREATE DATABASE hotel_rs_db;
```

### Error: "package javax.servlet does not exist"
**Solution:** 
1. Reload Maven dependencies
2. File → Invalidate Caches → Restart
3. Rebuild project

### Error: "You have an error in your SQL syntax"
**Solution:** Already fixed! `schema.sql` now uses MySQL syntax.

### Error: "Could not initialize class org.example.hotelrs.util.DbConnectionManager"
**Check:**
1. `db.properties` file exists in `src/main/resources/`
2. All properties are correctly set
3. MySQL server is running
4. Database `hotel_rs_db` exists

## Verify Successful Deployment

### 1. Check Console Output
Should see:
```
INFO: Deployment of web application archive [Hotel_R_S.war] has finished in [xxx] ms
INFO: Starting ProtocolHandler ["http-nio-8080"]
INFO: Server startup in [xxxx] milliseconds
```

### 2. Check Database Tables
```sql
USE hotel_rs_db;
SHOW TABLES;
-- Should show: users, room_types, reservations

SELECT * FROM users;
-- Should show default admin user
```

### 3. Access Application
Open browser: `http://localhost:8080/Hotel_R_S/`

Should see:
- **Welcome to Ocean View Resort** landing page
- Login and Register buttons

### 4. Test Login
**Default Admin Credentials:**
- Username: `admin`
- Password: `admin123`

**Expected:** Should redirect to dashboard after login

## Post-Deployment Troubleshooting

### If 404 Error After Login
Check `web.xml` and servlet mappings are correct.

### If Blank Page
- Check browser console (F12) for JavaScript errors
- Check Tomcat logs for JSP compilation errors

### If "javax.servlet" Errors Persist
1. Stop Tomcat completely
2. Clean: `mvn clean`
3. Delete `.idea` folder (IntelliJ will regenerate)
4. Reimport project: **File → Open** → select `pom.xml`
5. Reload Maven dependencies
6. Rebuild and redeploy

## Success Criteria
✅ Tomcat starts without errors
✅ Database tables created automatically
✅ Default admin user inserted
✅ Application accessible at `http://localhost:8080/Hotel_R_S/`
✅ Can login with admin/admin123
✅ Dashboard loads successfully

---

**If deployment still fails after these steps, check Tomcat logs at:**
- IntelliJ Console output
- `<TOMCAT_HOME>/logs/catalina.out`
- `<TOMCAT_HOME>/logs/localhost.YYYY-MM-DD.log`

Look for stack traces and share the specific error message for further help.

