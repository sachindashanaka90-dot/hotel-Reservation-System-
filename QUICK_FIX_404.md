# ⚡ QUICK FIX FOR HTTP 404 ERROR

## 🎯 The Problem
You're seeing: **HTTP 404 - Not Found**  
This means: The application isn't deployed to Tomcat

## ✅ The Solution

### OPTION 1: IntelliJ Smart Deploy (EASIEST - 5 minutes)

1. **Run → Edit Configurations**
2. **Click "+" → Select "Tomcat Server"**
3. **Set Application server** to your Tomcat 9.0.115
4. **Set Application context** to: `/Hotel_R_S`
5. **Click Green Run ▶️ Button**
6. **Open browser**: `http://localhost:8080/Hotel_R_S`

✅ **Done!**

---

### OPTION 2: Manual Maven Build (10 minutes)

1. **Open Command Prompt** (not PowerShell)
2. **Navigate**: `cd C:\Users\Asus\IdeaProjects\Hotel_R_S`
3. **Build**: `mvn clean package -DskipTests`
4. **Wait for**: "BUILD SUCCESS"
5. **Copy**: `target/Hotel_R_S.war`
6. **Paste to**: `C:\apache-tomcat-9.0.115\webapps\`
7. **Restart Tomcat**
8. **Open**: `http://localhost:8080/Hotel_R_S`

✅ **Should work!**

---

## 🔍 Verify It's Working

| Check | Expected |
|-------|----------|
| Tomcat running? | Go to `http://localhost:8080` → See Tomcat page |
| App deployed? | Check: `C:\apache-tomcat-9.0.115\webapps\` → See `Hotel_R_S` folder |
| Correct URL? | Use: `http://localhost:8080/Hotel_R_S` (NOT just `localhost:8080`) |
| Page loads? | See login form |
| Login works? | admin / admin123 → Dashboard appears |

---

## 📋 Login Credentials

```
Username: admin
Password: admin123
```

---

## 💡 Most Common Reasons for 404

1. **WAR not built** → Solution: Run Maven or use IntelliJ build
2. **WAR not deployed** → Solution: Copy to webapps/ folder
3. **Tomcat not running** → Solution: Start Tomcat (startup.bat)
4. **Wrong URL** → Solution: Use `/Hotel_R_S` not just `/`
5. **Database initializing** → Solution: Wait 10 seconds

---

## 🆘 Emergency Reset

If nothing works:

```bash
1. Stop Tomcat
2. Delete: C:\apache-tomcat-9.0.115\webapps\Hotel_R_S\
3. Delete: C:\apache-tomcat-9.0.115\webapps\Hotel_R_S.war
4. In IntelliJ: Run → Build → Rebuild Project
5. Click Green Run Button
6. Wait 15 seconds
7. Try: http://localhost:8080/Hotel_R_S
```

---

## 📞 Need Help?

See full guides:
- **DEPLOYMENT_FIX_GUIDE.md** - Detailed troubleshooting
- **EXACT_STEPS_FIX_404.txt** - Step-by-step walkthrough
- **QUICKSTART.md** - General setup
- **README.md** - Project overview

---

**Status**: 🟡 Application not deployed - Follow steps above to fix!

