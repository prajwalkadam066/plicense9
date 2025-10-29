# Quick Fix: Notification Settings Error 🚀

## Problem
❌ "Database connection failed"
❌ "Unexpected token '<', is not valid JSON"

## Solution (3 Steps)

### Step 1: Upload Fixed File ⬆️
Upload `api/notification_settings.php` to cPanel:
```
/public_html/License/api/notification_settings.php
```

### Step 2: Verify Database Has User 👤
cPanel → phpMyAdmin → Run this SQL:
```sql
SELECT * FROM users LIMIT 1;
```

**If EMPTY, run this:**
```sql
INSERT INTO users (id, username, email, password) VALUES 
('550e8400-e29b-41d4-a716-446655440000', 'admin', 'admin@example.com', '$2y$10$abcdefghijklmnopqrstuv');
```

### Step 3: Test 🧪
1. Open: https://cybaemtech.net/License/notifications
2. Select notification days
3. Save settings
4. ✅ Should work!

---

## What Was Fixed

| Issue | Before | After |
|-------|--------|-------|
| Database Host | `82.25.105.94` | `localhost` ✅ |
| UUID Function | `DEFAULT (UUID())` | Manual PHP UUID ✅ |
| Boolean Type | `BOOLEAN` | `TINYINT(1)` ✅ |
| Foreign Key | `FOREIGN KEY` | Removed ✅ |

---

## Quick Troubleshooting

### Still Getting Error?

**Check 1:** Database name correct?
```
Database: cybaemtechnet_LMS_Project
User: cybaemtechnet_LMS_Project
Password: PrajwalAK12
```

**Check 2:** Error logs
cPanel → Error Logs → Check latest error

**Check 3:** Test API directly
```
https://cybaemtech.net/License/api/notification_settings.php
```
Should return JSON, not HTML error

---

## Done! ✅
Ab notification settings save ho jayegi without error!
