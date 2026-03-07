# HTTP 404 Error - Deployment Fix Guide

## 🔴 Problem: HTTP 404 - Not Found

You're seeing:
```
HTTP Status 404 - Not Found
Description: The origin server did not find a current representation for the target resource
Apache Tomcat/9.0.115
```

This means your application isn't deployed correctly.

---

## ✅ Solution - Step by Step

### OPTION 1: Using IntelliJ IDEA (RECOMMENDED FOR YOUR SETUP)

IntelliJ has Smart Tomcat integration which is simpler than manual deployment.

**Step 1: Open IntelliJ with the project**
- Open IntelliJ IDEA
- File → Open → Select `C:\Users\Asus\IdeaProjects\Hotel_R_S`
- Wait for it to load

**Step 2: Configure Tomcat in IntelliJ**
- Go to: Run → Edit Configurations...
- Click the "+" button to add new configuration
- Select "Tomcat Server" (or "Smart Tomcat" if available)
- Configure:
  - **Name**: Hotel Reservation System
  - **Application server**: Select your Tomcat 9.0.115 installation
  - **VM options**: Leave blank
  - **Deployment**: Click "Fix" or add artifact
  - **Application context**: Change from "/" to "/Hotel_R_S"

**Step 3: Deploy & Run**
- Click the green "Run" button (or press Shift+F10)
- IntelliJ will build and deploy automatically

**Step 4: Access the app**
- Browser should open automatically to: `http://localhost:8080/Hotel_R_S`
- If not, manually go to that URL

---

### OPTION 2: Manual Maven Build (If Maven is installed)

**Windows Command Line:**
```bash
cd C:\Users\Asus\IdeaProjects\Hotel_R_S
mvn clean package -DskipTests
```

This creates: `target/Hotel_R_S.war`

**Then deploy:**
1. Copy `target/Hotel_R_S.war` to `C:\apache-tomcat-9.0.115\webapps\` (or your Tomcat location)
2. Restart Tomcat
3. Access: `http://localhost:8080/Hotel_R_S`

---

### OPTION 3: Check if Tomcat is Running Correctly

**1. Verify Tomcat is running:**
```
http://localhost:8080
```
- You should see Tomcat Manager page (or a Tomcat welcome page)
- If you don't see anything, Tomcat isn't running

**2. Start Tomcat (if not running):**

Windows:
```
C:\apache-tomcat-9.0.115\bin\startup.bat
```

Or look for Tomcat in System Tray and start it from there.

**3. Check webapps folder:**
```
C:\apache-tomcat-9.0.115\webapps\
```
- Look for `Hotel_R_S.war` or `Hotel_R_S/` folder
- If nothing is there, application isn't deployed

---

## 🔍 Troubleshooting: Why 404?

| Issue | Solution |
|-------|----------|
| WAR file not built | Run Maven build or use IntelliJ to build |
| WAR not in webapps/ | Copy `target/Hotel_R_S.war` to webapps folder |
| Tomcat not running | Start Tomcat (startup.bat) |
| Wrong URL | Use `http://localhost:8080/Hotel_R_S` |
| Wrong context path | Make sure it's not `/` but `/Hotel_R_S` |
| Old WAR cached | Delete old folder: `webapps/Hotel_R_S/` and restart |

---

## 📍 Correct URLs

| What You Want | URL | Status |
|---------------|-----|--------|
| Home Page | `http://localhost:8080/Hotel_R_S` | ✅ Correct |
| Login | `http://localhost:8080/Hotel_R_S/login` | ✅ Correct |
| Dashboard | `http://localhost:8080/Hotel_R_S/dashboard` | ✅ Correct |
| Tomcat Manager | `http://localhost:8080/manager/html` | ✅ Correct |
| Just localhost | `http://localhost:8080` | ✅ Shows Tomcat page |

**WRONG URLs (will give 404):**
- `http://localhost:8080/` (missing /Hotel_R_S)
- `http://localhost:8080/Hotel_R_S/` (trailing slash sometimes causes issues)
- `http://localhost:8080/index.jsp` (missing context)

---

## ⚡ QUICKEST FIX (5 minutes)

1. **Open IntelliJ IDEA**
2. **File → Open** → Select Hotel_R_S folder
3. **Run → Edit Configurations...**
4. **Add Tomcat Server** configuration
5. **Click Green Run Button**
6. **Access**: `http://localhost:8080/Hotel_R_S`

**Done!** Application should load.

---

## 🛠️ If IntelliJ Smart Tomcat Doesn't Work

**Manual step-by-step deployment:**

1. **Build with Maven:**
   ```bash
   mvn clean package -DskipTests
   ```
   This creates: `target/Hotel_R_S.war`

2. **Stop Tomcat** (if running)

3. **Delete old deployment:**
   ```
   Delete: C:\apache-tomcat-9.0.115\webapps\Hotel_R_S\
   ```

4. **Copy WAR file:**
   ```
   Copy: target/Hotel_R_S.war
   To: C:\apache-tomcat-9.0.115\webapps\
   ```

5. **Start Tomcat:**
   ```
   C:\apache-tomcat-9.0.115\bin\startup.bat
   ```

6. **Wait 10 seconds** for Tomcat to extract and deploy

7. **Access:**
   ```
   http://localhost:8080/Hotel_R_S
   ```

---

## 📋 Checklist Before Accessing App

- [ ] Tomcat is running (can access `http://localhost:8080`)
- [ ] Hotel_R_S.war is in `webapps/` folder
- [ ] Folder `webapps/Hotel_R_S/` exists after deployment
- [ ] No errors in `catalina.out` log file
- [ ] Using correct URL: `http://localhost:8080/Hotel_R_S`
- [ ] Browser cache cleared (Ctrl+Shift+Del)

---

## 📊 Verify Deployment Was Successful

Check Tomcat's logs:
```
C:\apache-tomcat-9.0.115\logs\catalina.log
```

Look for lines like:
```
INFO: Deployment of web application archive [Hotel_R_S.war] has started
INFO: Deployment of web application archive [Hotel_R_S.war] has finished
```

If you see errors, that's the problem to fix.

---

## 🆘 Still Getting 404?

Try this diagnostic:

**1. Is Tomcat running?**
```
http://localhost:8080
```
- Should show Tomcat page
- If not: Start Tomcat

**2. Is the app deployed?**
```
Check: C:\apache-tomcat-9.0.115\webapps\
```
- Should see `Hotel_R_S` folder or `Hotel_R_S.war`
- If not: Copy WAR file there

**3. Is database initializing?**
- Check Tomcat logs for database errors
- App initializes H2 database on first run

**4. Clear everything and redeploy:**
```
1. Stop Tomcat
2. Delete: webapps/Hotel_R_S folder
3. Copy: target/Hotel_R_S.war to webapps/
4. Start Tomcat
5. Wait 15 seconds
6. Access: http://localhost:8080/Hotel_R_S
```

---

## ✅ Success Indicators

When deployment is successful, you'll see:
- ✅ Page loads (no 404)
- ✅ Login form displays
- ✅ Can login with: admin/admin123
- ✅ Dashboard appears after login
- ✅ All menus are clickable

---

## 📞 Need More Help?

See detailed guides:
- **README.md** - Overview
- **QUICKSTART.md** - Setup guide
- **IMPLEMENTATION.md** - Technical details

All files are in: `C:\Users\Asus\IdeaProjects\Hotel_R_S`

---

**Last Resort: Use IntelliJ Smart Tomcat** - It handles all deployment automatically!


