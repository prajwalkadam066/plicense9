# 🗄️ Complete Database Setup Guide / पूर्ण Database सेटअप गाइड

## ✅ क्या Updated किया गया है?

मैंने **`mysql-queries-FIXED.sql`** file को पूरी तरह से update कर दिया है। अब इसमें **सभी 10 tables** का complete setup है!

---

## 📋 Database में कौन-कौन से Tables हैं?

### सभी 10 Tables की List:

1. **`users`** - User accounts (admin, accounts, user)
2. **`clients`** - Client information
3. **`currencies`** - Currency details (INR, USD, EUR, etc.)
4. **`vendors`** - Vendor information ✅ (Now Fixed!)
5. **`tools`** - Software tools catalog
6. **`license_purchases`** - Main license tracking table
7. **`license_allocations`** - License assignments
8. **`email_notifications`** - Email notification logs
9. **`notification_settings`** - User notification preferences
10. **`license_usage_logs`** - License usage tracking

---

## 🚀 cPanel पर कैसे Setup करें?

### विधि 1: पूरा Fresh Setup (Recommended)

अगर आप चाहते हैं कि सब कुछ fresh setup हो जाए:

#### Step 1: cPanel Login करें
```
URL: https://cybaemtech.net:2083
```

#### Step 2: phpMyAdmin खोलें
- cPanel dashboard में **phpMyAdmin** icon पर click करें

#### Step 3: Database Select करें
- Left sidebar में अपना database click करें: **`cybaemtechnet_LMS_Project`**

#### Step 4: पुराने Tables Drop करें (Optional - सावधानी से!)
⚠️ **चेतावनी:** इससे सारा data delete हो जाएगा!

```sql
DROP TABLE IF EXISTS license_usage_logs;
DROP TABLE IF EXISTS notification_settings;
DROP TABLE IF EXISTS email_notifications;
DROP TABLE IF EXISTS license_allocations;
DROP TABLE IF EXISTS license_purchases;
DROP TABLE IF EXISTS tools;
DROP TABLE IF EXISTS vendors;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS currencies;
DROP TABLE IF EXISTS users;
```

#### Step 5: Complete SQL File Run करें
1. **SQL** tab पर click करें
2. `mysql-queries-FIXED.sql` file की पूरी content copy करें
3. SQL box में paste करें
4. **Go** button पर click करें

---

### विधि 2: केवल Missing Tables Add करें

अगर आप existing data रखना चाहते हैं:

#### केवल Vendors Table Add करें:
```sql
CREATE TABLE IF NOT EXISTS `vendors` (
    `id` CHAR(36) PRIMARY KEY,
    `name` VARCHAR(255) NOT NULL,
    `contact_person` VARCHAR(255) DEFAULT NULL,
    `email` VARCHAR(255) DEFAULT NULL,
    `phone` VARCHAR(50) DEFAULT NULL,
    `address` TEXT DEFAULT NULL,
    `company_name` VARCHAR(255) DEFAULT NULL,
    `gst_treatment` VARCHAR(100) DEFAULT NULL,
    `source_of_supply` VARCHAR(100) DEFAULT NULL,
    `gst` VARCHAR(50) DEFAULT NULL,
    `currency_id` CHAR(36) DEFAULT NULL,
    `mode_of_payment` VARCHAR(100) DEFAULT NULL,
    `amount` DECIMAL(15,2) DEFAULT NULL,
    `quantity` INT DEFAULT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX `idx_vendors_name` (`name`),
    INDEX `idx_vendors_currency_id` (`currency_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

---

## 🔍 Verification / जांच कैसे करें?

### सभी Tables देखें:
```sql
SHOW TABLES;
```

**Expected Result:** आपको 10 tables दिखनी चाहिए:
- clients
- currencies
- email_notifications
- license_allocations
- license_purchases
- license_usage_logs
- notification_settings
- tools
- users
- vendors ✅

### Specific Table की Structure देखें:
```sql
DESCRIBE vendors;
```

### Table में कितने Records हैं:
```sql
SELECT 'users' as table_name, COUNT(*) as count FROM users
UNION ALL
SELECT 'clients', COUNT(*) FROM clients
UNION ALL
SELECT 'currencies', COUNT(*) FROM currencies
UNION ALL
SELECT 'vendors', COUNT(*) FROM vendors
UNION ALL
SELECT 'tools', COUNT(*) FROM tools
UNION ALL
SELECT 'license_purchases', COUNT(*) FROM license_purchases;
```

---

## 📊 Default Data क्या Insert होगा?

### 1. Default Users:
```
Email: rohan.bhosale@cybaemtech.com
Password: password
Role: admin

Email: accounts@cybaemtech.com
Password: password
Role: accounts
```

⚠️ **Production में password जरूर बदलें!**

### 2. Default Currencies:
- INR - Indian Rupee (₹) - Default
- USD - US Dollar ($)
- EUR - Euro (€)
- AED - UAE Dirham (د.إ)
- GBP - British Pound (£)
- JPY - Japanese Yen (¥)
- CNY - Chinese Yuan (¥)
- SGD - Singapore Dollar (S$)
- AUD - Australian Dollar (A$)
- CAD - Canadian Dollar (C$)

---

## ⚙️ Foreign Keys के बारे में

`mysql-queries-FIXED.sql` में **STEP 3** foreign keys add करता है।

### अगर Foreign Key Error आए तो:
1. ✅ Ignore कर सकते हैं - Application बिना foreign keys के भी काम करेगी
2. ✅ STEP 3 को skip कर दें
3. ✅ या फिर केवल STEP 1, 2, और 4 run करें

Foreign keys **optional** हैं - application performance के लिए helpful हैं लेकिन जरूरी नहीं।

---

## 🎯 Common Queries (Useful Commands)

### सभी Active Licenses देखें:
```sql
SELECT 
  lp.*,
  c.name as client_name,
  c.email as client_email,
  DATEDIFF(lp.expiration_date, NOW()) as days_until_expiry
FROM license_purchases lp
LEFT JOIN clients c ON lp.client_id = c.id
WHERE lp.expiration_date >= NOW()
ORDER BY lp.expiration_date ASC;
```

### Expiring Soon Licenses (30 days):
```sql
SELECT 
  lp.tool_name,
  c.name as client_name,
  lp.expiration_date,
  DATEDIFF(lp.expiration_date, NOW()) as days_remaining
FROM license_purchases lp
LEFT JOIN clients c ON lp.client_id = c.id
WHERE lp.expiration_date BETWEEN NOW() AND DATE_ADD(NOW(), INTERVAL 30 DAY)
ORDER BY lp.expiration_date ASC;
```

### सभी Vendors देखें:
```sql
SELECT * FROM vendors ORDER BY name;
```

### सभी Clients देखें:
```sql
SELECT * FROM clients ORDER BY name;
```

---

## 🐛 Troubleshooting / समस्या समाधान

### Problem 1: "Table already exists" error
**Solution:** ✅ यह normal है! `IF NOT EXISTS` clause इसे skip कर देगा। आपका data safe है।

### Problem 2: Foreign key constraint errors
**Solution:** ✅ STEP 3 को skip करें। Application बिना foreign keys के काम करेगी।

### Problem 3: UUID() function doesn't work
**Solution:** ✅ Older MySQL version हो सकता है। PHP code खुद UUID generate करेगा।

### Problem 4: Vendor add नहीं हो रहा
**Solution:** ✅ Check करें कि `vendors` table बनी है या नहीं:
```sql
SHOW TABLES LIKE 'vendors';
```

---

## 📁 Files Updated

1. ✅ **`mysql-queries-FIXED.sql`** - Complete database setup (सभी 10 tables)
2. ✅ **`api/cpanel_setup.sql`** - Vendors table added
3. ✅ **`CPANEL_VENDOR_FIX.md`** - Vendor-specific fix guide
4. ✅ **`DATABASE_COMPLETE_SETUP_HINDI.md`** - यह guide (Hindi + English)

---

## 🎉 Testing / Test कैसे करें?

### 1. Login Test:
```
URL: https://cybaemtech.net/License/
Email: rohan.bhosale@cybaemtech.com
Password: password
```

### 2. Vendor Add Test:
1. **Vendors** page पर जाएं
2. **Add Vendor** button click करें
3. Details fill करें
4. Save करें
5. ✅ Success message दिखना चाहिए

### 3. Client Add Test:
1. **Clients** page पर जाएं
2. **Add Client** button click करें
3. Details fill करें
4. Save करें

### 4. License Add Test:
1. **Licenses** page पर जाएं
2. **Add License** button click करें
3. Details fill करें (Client select करें)
4. Save करें

---

## 📞 Support

अगर कोई problem हो तो:
1. Browser console check करें (F12 → Console tab)
2. cPanel error logs check करें
3. Database में सभी tables हैं या नहीं verify करें
4. API endpoints test करें

---

## ✅ Checklist

Setup के बाद यह checklist follow करें:

- [ ] सभी 10 tables बन गए हैं (`SHOW TABLES;`)
- [ ] Default users insert हुए हैं
- [ ] Default currencies insert हुए हैं
- [ ] Vendor add test successful
- [ ] Client add test successful
- [ ] License add test successful
- [ ] Login working properly
- [ ] Dashboard data load हो रहा है

---

**Last Updated:** October 29, 2025  
**Status:** ✅ Complete & Ready to Use  
**Total Tables:** 10  
**Compatibility:** MySQL 5.7+, MariaDB 10.2+, cPanel Compatible
