# cPanel Deployment Checklist

## Issues Fixed in This Update

### 1. ✅ TypeError: Cannot read properties of null (reading 'split')
**Problem**: The application was crashing when trying to display licenses with null/undefined date fields.

**Solution**: Added null checks before calling `.split()` on date fields in `src/components/ManageLicenseModal.tsx`.

**Files Modified**:
- `src/components/ManageLicenseModal.tsx` - Added safety checks for `purchase_date` and `expiration_date`

---

## Required cPanel Configuration

To resolve the **503 Service Unavailable** errors and blank data issues, please verify the following on your cPanel deployment:

### 1. Database Connection
Ensure your MySQL database credentials are correctly set in the API configuration:

**Check**: `/License/api/config.php` (or wherever your database config is)

Required database settings:
```php
define('DB_HOST', 'localhost'); // or your database host
define('DB_USER', 'your_db_user');
define('DB_PASS', 'your_db_password');
define('DB_NAME', 'your_db_name');
```

**Test database connection**:
- Navigate to: `https://cybaemtech.net/License/api/licenses.php`
- You should see a JSON response, not a 503 error

### 2. API File Structure
Verify that all PHP API files exist in the correct location:

```
/public_html/
└── License/
    ├── api/
    │   ├── licenses.php
    │   ├── clients.php
    │   ├── login.php
    │   └── config.php (database configuration)
    ├── dist/ (built frontend files)
    └── index.html
```

### 3. PHP File Permissions
Ensure PHP files have correct permissions:
```bash
chmod 644 /License/api/*.php
chmod 755 /License/api/
```

### 4. .htaccess Configuration
Check if you have a `.htaccess` file in `/License/` directory with proper rewrite rules:

```apache
# Example .htaccess for /License/ directory
RewriteEngine On

# API requests should go to PHP files
RewriteRule ^api/(.*)\.php$ api/$1.php [L]

# Frontend routes should serve index.html
RewriteCond %{REQUEST_FILENAME} !-f
RewriteCond %{REQUEST_FILENAME} !-d
RewriteRule ^(.*)$ index.html [L]
```

### 5. Database Tables
Ensure the following tables exist in your MySQL database:
- `license_purchases`
- `clients`
- `users` (if using authentication)

### 6. CORS Headers
If you're getting CORS errors, add this to your PHP files or `.htaccess`:

```php
// In PHP files (e.g., licenses.php)
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization");
```

---

## Testing the Deployment

After verifying the above configuration:

1. **Test API Endpoint**:
   - Visit: `https://cybaemtech.net/License/api/licenses.php`
   - Should return JSON data, not 503 error

2. **Test Frontend**:
   - Visit: `https://cybaemtech.net/License/`
   - Login with your credentials
   - Navigate to Licenses page
   - Try creating a new license

3. **Check Browser Console**:
   - Open Developer Tools (F12)
   - Look for any remaining errors
   - The TypeError should now be fixed

---

## Common Issues and Solutions

### Issue: "503 Service Unavailable"
**Cause**: Database connection failed or PHP files missing
**Solution**: Check database credentials and file paths

### Issue: "404 Not Found" for API calls
**Cause**: PHP files not in correct location or .htaccess misconfigured
**Solution**: Verify file structure and .htaccess rules

### Issue: Data not loading after login
**Cause**: API returning errors or database empty
**Solution**: Check API endpoints directly and verify database has data

### Issue: CORS errors in browser console
**Cause**: Missing CORS headers
**Solution**: Add CORS headers to PHP files

---

## Next Steps After This Update

1. Rebuild the frontend:
   ```bash
   npm run build
   ```

2. Upload the `dist/` folder contents to `/License/` on cPanel

3. Verify all PHP API files are in `/License/api/` directory

4. Test the application at `https://cybaemtech.net/License/`

5. If still having issues, check:
   - PHP error logs in cPanel
   - MySQL connection in phpMyAdmin
   - Browser console for specific errors

---

## Need More Help?

If you continue to see issues after checking all of the above:
1. Check your cPanel error logs
2. Verify PHP version (should be 7.4 or higher)
3. Ensure MySQL service is running
4. Test database connection via phpMyAdmin
