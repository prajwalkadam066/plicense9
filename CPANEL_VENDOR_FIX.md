# cPanel Vendor Addition Fix / Vendor Add करने की समस्या का समाधान

## समस्या (Problem)
जब आप Replit या localhost पर vendor add करते हैं तो वह ठीक से काम करता है, लेकिन cPanel पर vendor add करते समय error आ रहा है।

**कारण (Reason):** cPanel database में `vendors` table नहीं है।

---

## समाधान (Solution)

### विकल्प 1: cPanel के माध्यम से (Recommended)

#### Step 1: cPanel में Login करें
1. अपने cPanel account में login करें: `https://cybaemtech.net:2083`
2. **phpMyAdmin** खोलें

#### Step 2: Database Select करें
1. Left sidebar में अपना database select करें: `cybaemtechnet_LMS_Project`
2. ऊपर **SQL** tab पर click करें

#### Step 3: Vendors Table Create करें
नीचे दिए गए SQL query को copy करके SQL tab में paste करें और **Go** button पर click करें:

```sql
-- Vendors Table Create करें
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

#### Step 4: Verify करें
नीचे दी गई query run करके verify करें कि table बन गई है:

```sql
SHOW TABLES LIKE 'vendors';
```

Result में आपको `vendors` table दिखनी चाहिए।

---

### विकल्प 2: पूरा Database Re-setup (If needed)

अगर आप पूरा database fresh setup करना चाहते हैं:

1. cPanel phpMyAdmin में login करें
2. अपना database select करें
3. **Import** tab पर click करें
4. `api/cpanel_setup.sql` file upload करें
5. **Go** button पर click करें

**⚠️ चेतावनी (Warning):** इससे आपका पुराना data delete हो जाएगा! पहले backup जरूर लें।

---

## Verification / जांच करें

Vendor add करके test करें:

1. अपनी website पर जाएं: `https://cybaemtech.net/License/`
2. Login करें
3. **Vendors** page पर जाएं
4. **Add Vendor** button पर click करें
5. Vendor details भरें और save करें

अगर vendor successfully add हो जाए तो fix काम कर रहा है! ✅

---

## Technical Details (For Developers)

### What was fixed:
1. ✅ Added `vendors` table to `api/cpanel_setup.sql`
2. ✅ Updated `mysql-queries-FIXED.sql` to use `VARCHAR(36)` for vendor ID (UUID compatible)
3. ✅ Ensured consistency between database schema and PHP controller

### Files Modified:
- `api/cpanel_setup.sql` - Added vendors table creation
- `mysql-queries-FIXED.sql` - Changed vendor id from INT to VARCHAR(36)

### API Endpoint:
- **POST** `/api/vendors` - Create vendor
- **GET** `/api/vendors` - List all vendors
- **PUT** `/api/vendors/{id}` - Update vendor
- **DELETE** `/api/vendors/{id}` - Delete vendor

---

## अगर फिर भी Problem हो (If Still Having Issues)

1. Browser cache clear करें (Ctrl + F5)
2. Check करें कि सही database में table बनी है या नहीं
3. PHP error logs check करें cPanel में
4. Contact करें अगर problem बनी रहे

---

**Last Updated:** October 29, 2025
**Status:** ✅ Fixed and Ready
