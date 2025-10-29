# Notification Settings Deployment Fix 🔧

## Problem Fixed
**Error:** "Database connection failed" aur "Unexpected token '<', is not valid JSON"

## Root Causes Found & Fixed:

### 1. ✅ Wrong Database Host
**Problem:** `82.25.105.94` use kar rahe the (remote IP)
**Fix:** `localhost` use karna hai cPanel par

### 2. ✅ MySQL Version Compatibility
**Problem:** `DEFAULT (UUID())` function older MySQL mein support nahi karta
**Fix:** Removed automatic UUID generation, ab PHP manually generate karega

### 3. ✅ Data Type Issues
**Problem:** `BOOLEAN` type purane MySQL mein nahi hai
**Fix:** Changed to `TINYINT(1)`

### 4. ✅ Foreign Key Constraints
**Problem:** Agar `users` table nahi hai to FOREIGN KEY fail hota hai
**Fix:** Removed FOREIGN KEY constraint from auto-creation

---

## Fixed File

**File:** `api/notification_settings.php`

### Key Changes:
```php
// ✅ Changed host to localhost
$host = getenv('MYSQL_HOST') ?: 'localhost';

// ✅ MySQL 5.7+ compatible table structure
CREATE TABLE IF NOT EXISTS notification_settings (
    id CHAR(36) PRIMARY KEY,              -- No DEFAULT (UUID())
    user_id CHAR(36) UNIQUE,
    email_notifications_enabled TINYINT(1) DEFAULT 1,  -- Changed from BOOLEAN
    notification_days VARCHAR(50) DEFAULT '45,30,15,7,5,1,0',
    notification_time TIME DEFAULT '09:00:00',
    timezone VARCHAR(50) DEFAULT 'UTC',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_notification_settings_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
```

---

## Deployment Steps

### Step 1: Upload Fixed File
Upload `api/notification_settings.php` to:
```
/public_html/License/api/notification_settings.php
```

### Step 2: Verify Database Credentials
cPanel → File Manager → Check if database details correct hain:
- **Database Name:** `cybaemtechnet_LMS_Project`
- **Username:** `cybaemtechnet_LMS_Project`
- **Password:** `PrajwalAK12`

### Step 3: Test the API

#### Test 1: Check if API responds
Open browser aur visit karo:
```
https://cybaemtech.net/License/api/notification_settings.php
```

**Expected Response (JSON):**
```json
{
  "success": true,
  "data": {
    "email_notifications_enabled": true,
    "notification_days": [45, 30, 15, 7, 5, 1, 0],
    "notification_time": "09:00",
    "timezone": "UTC"
  },
  "message": "Default settings returned (no user settings found)"
}
```

**If you get HTML error page:**
- Database connection issue hai
- Go to Troubleshooting section below

#### Test 2: Save Settings
1. Go to: https://cybaemtech.net/License/notifications
2. Select notification days (45, 30, 15, 7, 5, 1, 0)
3. Set notification time
4. Click "Save Settings"

**Expected Result:** ✅ "Settings saved successfully!" message

---

## Troubleshooting

### Error 1: "Database connection failed"

#### Check 1: Verify Database Exists
cPanel → phpMyAdmin → Check if `cybaemtechnet_LMS_Project` database exists

**If NOT exists:**
```sql
CREATE DATABASE cybaemtechnet_LMS_Project 
CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

#### Check 2: Verify Database User Permissions
cPanel → MySQL Databases → Check if user `cybaemtechnet_LMS_Project` has ALL PRIVILEGES

**If NOT:**
```sql
GRANT ALL PRIVILEGES ON cybaemtechnet_LMS_Project.* 
TO 'cybaemtechnet_LMS_Project'@'localhost';
FLUSH PRIVILEGES;
```

#### Check 3: Verify Users Table Exists
phpMyAdmin → `cybaemtechnet_LMS_Project` → Check if `users` table exists

**If NOT exists:**
Run this SQL:
```sql
CREATE TABLE users (
    id CHAR(36) PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert a test user
INSERT INTO users (id, username, email, password) VALUES 
('550e8400-e29b-41d4-a716-446655440000', 'admin', 'admin@example.com', '$2y$10$abcdefghijklmnopqrstuv');
```

#### Check 4: Check PHP Error Logs
cPanel → Error Logs → Check for specific error message

Common errors:
- `Access denied for user` → Password wrong hai
- `Unknown database` → Database name wrong hai
- `Connection refused` → MySQL service down hai

---

### Error 2: "Unexpected token '<', is not valid JSON"

**Meaning:** PHP file HTML error page return kar rahi hai instead of JSON

**Cause:** Fatal error in PHP file (syntax error ya database connection fail)

**Solution:**
1. Check PHP error logs (cPanel → Error Logs)
2. Verify file uploaded correctly (no corruption)
3. Check file permissions (should be 644)

---

### Error 3: "No user found in database"

**Meaning:** `users` table empty hai

**Solution:**
```sql
INSERT INTO users (id, username, email, password) VALUES 
('550e8400-e29b-41d4-a716-446655440000', 'admin', 'admin@example.com', '$2y$10$abcdefghijklmnopqrstuv');
```

---

## Quick Test Commands

### Test 1: Check Database Connection (phpMyAdmin)
```sql
SELECT 1;
```
**Expected:** Returns 1

### Test 2: Check Users Table
```sql
SELECT * FROM users LIMIT 1;
```
**Expected:** At least 1 user

### Test 3: Check Notification Settings Table
```sql
SHOW TABLES LIKE 'notification_settings';
```
**Expected:** Shows table name if exists

### Test 4: Direct API Test (Browser Console)
```javascript
fetch('https://cybaemtech.net/License/api/notification_settings.php')
  .then(r => r.json())
  .then(console.log)
  .catch(console.error)
```

---

## Database Host Settings for Different Environments

### cPanel Hosting (Production):
```php
$host = 'localhost';  // ✅ Correct
```

### Remote MySQL Server:
```php
$host = '82.25.105.94';  // Only if MySQL is on different server
```

### Replit Development:
```php
$host = getenv('MYSQL_HOST') ?: 'localhost';
```

---

## Final Checklist

Before marking as COMPLETE, verify:

- [ ] File uploaded to correct location
- [ ] Database credentials correct
- [ ] `users` table exists with at least 1 user
- [ ] API returns JSON (not HTML error)
- [ ] GET request works (fetch settings)
- [ ] POST request works (save settings)
- [ ] Frontend shows 7 notification day options: 45, 30, 15, 7, 5, 1, 0
- [ ] Settings save without errors
- [ ] No console errors in browser

---

## File Location Reference

```
/public_html/License/
├── api/
│   ├── notification_settings.php          ← Upload this file
│   ├── controllers/
│   │   ├── LicenseController.php         ← Already uploaded
│   │   ├── ClientController.php          ← Already uploaded
│   │   └── VendorsController.php         ← Already uploaded
│   └── config/
│       └── database.php
```

---

## Success Criteria

✅ Browser console shows NO errors
✅ Network tab shows 200 OK response
✅ Response is valid JSON (not HTML)
✅ Settings page loads without "Database connection failed"
✅ Can save notification settings
✅ All 7 notification day options visible

---

**Last Updated:** October 29, 2025
**Status:** Ready for Deployment 🚀
