# License Creation Fix for Production Deployment

## Problem
License creation was failing on production (cPanel) with 500 Internal Server Error.

## Root Causes Identified
1. **Missing `user_id` field**: PHP backend was not including the required `user_id` field when inserting licenses
2. **Incorrect ID handling**: PHP was using `lastInsertId()` for UUID-based primary keys instead of generating UUIDs

## Solutions Applied
Fixed `api/controllers/LicenseController.php`:
- Added `user_id` field retrieval from users table
- Implemented UUID generation function
- Updated INSERT statement to include both `id` and `user_id` fields

## Deployment Steps for cPanel

### Step 1: Upload Fixed File
Upload the updated `api/controllers/LicenseController.php` file to your cPanel hosting:
```
Path: /public_html/License/api/controllers/LicenseController.php
```

### Step 2: Verify Database Schema
Make sure your production database has the correct schema. The `license_purchases` table should have:
- `id` CHAR(36) PRIMARY KEY
- `user_id` CHAR(36) (NOT NULL or with proper foreign key)
- All other fields as per DATABASE_SETUP_GUIDE.md

### Step 3: Test the Fix
1. Go to: https://cybaemtech.net/License/licenses
2. Try creating a new license
3. Check browser console for any errors
4. Verify license appears in the list

### Step 4: Enable Error Logging (if issues persist)
If you still face issues, enable detailed error logging:

1. Edit `/public_html/License/api/config/constants.php`
2. Set: `define('APP_ENV', 'development');`
3. Try creating license again
4. Check error logs in cPanel or browser console
5. **IMPORTANT**: Set back to 'production' after debugging!

## Files Changed
- ✅ `api/controllers/LicenseController.php` - Fixed license creation with user_id and UUID

## What Was Fixed
```php
// Before (BROKEN):
- No user_id in INSERT
- Using lastInsertId() for UUID fields

// After (FIXED):
- Fetches user_id from database
- Generates proper UUID for license ID
- Includes both id and user_id in INSERT statement
```

## Verification Checklist
- [ ] Upload updated LicenseController.php to cPanel
- [ ] Clear any PHP opcode cache (if applicable)
- [ ] Test license creation on production
- [ ] Verify license appears in dashboard
- [ ] Check that license details are saved correctly

## Support
If you encounter any issues:
1. Check browser console for error messages
2. Check cPanel error logs
3. Verify database credentials in api/config/database.php
4. Ensure all required database tables exist
