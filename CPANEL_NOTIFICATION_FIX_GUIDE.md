# 🔧 cPanel Notification Settings Fix Guide

## समस्या (Problem)
cPanel par deployed application mein notification settings save karne par **500 Internal Server Error** aa raha hai.

## समाधान (Solution)

### चरण 1: Debug Version से Error Check Karein

1. **Debug file upload karein:**
   - `api/notification_settings_debug.php` file ko apne cPanel ke `public_html/License/api/` folder mein upload karein

2. **Browser console mein test karein:**
   - Apni website kholen: https://cybaemtech.net/License/notifications
   - Browser Developer Tools kholen (F12 press karein)
   - Console tab mein jaayein
   - Notification settings change karke "Save Settings" button click karein
   - Console mein error dekhein

3. **Ya direct test karein:**
   - Postman ya browser mein ye URL test karein:
   ```
   POST https://cybaemtech.net/License/api/notification_settings_debug.php
   ```
   - Body (JSON):
   ```json
   {
     "email_notifications_enabled": true,
     "notification_days": [45, 30, 15, 7, 5, 1, 0],
     "notification_time": "09:00",
     "timezone": "UTC"
   }
   ```

4. **Response mein aapko milega:**
   - Exact error message
   - Kis step par error aaya
   - Database connection status
   - Sabhi details

---

### चरण 2: Fixed Version Upload Karein

**Ye sabse important step hai!**

1. **Backup lein (Important!):**
   - Pehle purani file ka backup lein:
     - `api/notification_settings.php` ko rename karke `api/notification_settings_backup.php` kar dein

2. **Fixed file upload karein:**
   - `api/notification_settings_fixed.php` file ko apne cPanel ke `public_html/License/api/` folder mein upload karein
   
3. **File rename karein:**
   - cPanel File Manager mein jaayein
   - `notification_settings_fixed.php` ko rename karke `notification_settings.php` kar dein
   
   **YA**
   
   - Purani `notification_settings.php` file ko delete kar dein
   - `notification_settings_fixed.php` ko copy karke `notification_settings.php` naam se save kar dein

4. **File permissions check karein:**
   - File par right-click karein → "Change Permissions"
   - Permission set karein: **644** (rw-r--r--)
   - Click "Change Permissions"

---

### चरण 3: Test Karein

1. **Browser cache clear karein:**
   - Ctrl + Shift + Delete (Windows)
   - Cmd + Shift + Delete (Mac)
   - "Cached images and files" ko clear karein

2. **Website test karein:**
   - https://cybaemtech.net/License/notifications par jaayein
   - Notification settings change karein
   - "Save Settings" button click karein
   - Success message dekhna chahiye!

---

## 🔍 Common cPanel Issues aur Solutions

### Issue 1: Database Connection Error
**Error:** `Database connection failed`

**Solution:**
1. cPanel mein MySQL Databases section mein jaayein
2. Check karein:
   - Database name: `cybaemtechnet_LMS_Project`
   - Database user: `cybaemtechnet_LMS_Project`
   - User ko database se link kiya gaya hai
3. Agar nahi hai to:
   - Database user ko database se link karein
   - ALL PRIVILEGES dein

### Issue 2: Table Not Found Error
**Error:** `Table 'notification_settings' doesn't exist`

**Solution:**
Fixed file automatically table create kar dega. Agar nahi hua to manually:
1. cPanel → phpMyAdmin
2. Database select karein: `cybaemtechnet_LMS_Project`
3. SQL tab mein jaayein
4. Ye query run karein:

```sql
CREATE TABLE IF NOT EXISTS notification_settings (
    id CHAR(36) NOT NULL PRIMARY KEY,
    user_id CHAR(36) NOT NULL,
    email_notifications_enabled TINYINT(1) NOT NULL DEFAULT 1,
    notification_days VARCHAR(100) NOT NULL DEFAULT '45,30,15,7,5,1,0',
    notification_time TIME NOT NULL DEFAULT '09:00:00',
    timezone VARCHAR(50) NOT NULL DEFAULT 'UTC',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY unique_user_id (user_id),
    KEY idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

### Issue 3: PHP Version Issue
**Error:** `Syntax error` ya `Unexpected token`

**Solution:**
1. cPanel → MultiPHP Manager
2. Apne domain ke liye PHP 7.4 ya usse upar select karein
3. Recommended: PHP 8.0 ya 8.1

### Issue 4: File Permission Error
**Error:** `Permission denied`

**Solution:**
1. File Manager mein file par right-click
2. Permissions: **644** set karein
3. Folder permissions: **755** hone chahiye

### Issue 5: JSON Parse Error
**Error:** `Invalid JSON input`

**Solution:**
- Browser cache clear karein
- Hard refresh karein (Ctrl + F5)
- Developer tools → Network tab mein request payload check karein

---

## 📋 Quick Checklist

Upload karne se pehle check karein:

- [ ] Database credentials sahi hain
- [ ] Database user ko database se link kiya gaya hai
- [ ] `users` table mein kam se kam ek user hai
- [ ] PHP version 7.4+ hai
- [ ] File permissions correct hain (644)
- [ ] Folder permissions correct hain (755)

---

## 🆘 Emergency Fix

Agar abhi bhi kaam nahi kar raha:

1. **PHP Error Log Check karein:**
   - cPanel → Error Logs
   - Latest errors dekhein
   - Exact error message note karein

2. **Direct Database Test:**
   - phpMyAdmin se direct query run karein:
   ```sql
   SELECT * FROM notification_settings LIMIT 1;
   ```
   - Agar error aaye to table schema fix karein

3. **Server Logs:**
   - cPanel → Error Logs
   - Access Logs bhi check karein
   - 500 error ke exact time par kya log aaya dekhein

---

## 📞 Support Information

Agar abhi bhi problem hai to ye information provide karein:

1. Debug version ka complete response (JSON)
2. PHP error log se relevant errors
3. PHP version (cPanel mein dekh sakte hain)
4. Database connection test ka result

---

## ✅ Success Confirmation

Successfully fix ho gaya hai agar:

1. ✅ Notification settings save hote hain
2. ✅ Success message dikhta hai
3. ✅ Page reload karne par settings saved rahti hain
4. ✅ Browser console mein koi error nahi hai
5. ✅ Network tab mein API call 200 OK return karta hai

---

## 🔐 Security Note

**Important:** Fixed file mein database password hardcoded hai (`PrajwalAK12`). Ye temporary hai.

**Production ke liye:**
1. Password ko `.env` file mein store karein
2. `.env` file ko `.htaccess` se protect karein
3. Regular password changes karein

---

## 📝 Testing Steps

1. Settings change karein
2. Save click karein
3. Success message confirm karein
4. Page refresh karein (F5)
5. Settings preserved hain ya nahi check karein

---

Koi problem ho to debug file ka output share karein, main turant fix kar dunga! 🚀
