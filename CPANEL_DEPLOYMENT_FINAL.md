# 🚀 cPanel Deployment Guide - Final & Complete

## ✅ Files to Upload on cPanel

### Folder Structure on cPanel:

```
public_html/License/
│
├── index.html                    ← Main entry point (from dist/)
│
├── assets/                       ← All frontend assets (from dist/assets/)
│   ├── index-[hash].js          ← Compiled JavaScript
│   ├── index-[hash].css         ← Compiled CSS
│   └── Logo-[hash].png          ← Images
│
├── api/                          ← PHP Backend (already exists)
│   ├── index.php                ← API router
│   ├── notification_settings.php
│   ├── login.php
│   ├── currencies.php
│   ├── controllers/             ← PHP controllers
│   ├── config/                  ← PHP config
│   ├── middleware/              ← PHP middleware
│   ├── notifications/           ← Notification handlers
│   └── utils/                   ← PHP utilities
│
└── .htaccess                     ← Apache configuration (if exists)
```

---

## 📦 Step-by-Step Deployment

### Step 1: Build Production Files

**On Replit (already done):**
```bash
npm run build
```

This creates the `dist/` folder with optimized files.

---

### Step 2: Download Files from Replit

1. **Download dist folder:**
   - Files tab → `dist/` folder
   - Right-click → Download as ZIP
   - Extract on your computer

2. **Download api folder:**
   - Files tab → `api/` folder  
   - Right-click → Download as ZIP
   - Extract on your computer

---

### Step 3: Upload to cPanel

#### A. Upload Frontend Files (from dist/)

1. **Login to cPanel:**
   ```
   https://cybaemtech.net:2083
   ```

2. **Open File Manager:**
   - Navigate to: `public_html/License/`

3. **Backup old files (important!):**
   - Rename `index.html` → `index_OLD.html`
   - Rename `assets/` → `assets_OLD/`

4. **Upload new files:**
   - Upload `index.html` from `dist/`
   - Upload entire `assets/` folder from `dist/`
   
   **Result:**
   ```
   public_html/License/
   ├── index.html          (NEW - from dist/)
   └── assets/             (NEW - from dist/assets/)
   ```

#### B. Verify API Files (PHP Backend)

1. **Check if api/ folder exists:**
   ```
   public_html/License/api/
   ```

2. **Verify these files exist:**
   - ✅ `index.php` (main router)
   - ✅ `notification_settings.php`
   - ✅ All other PHP files

3. **If any file is missing:**
   - Upload from your downloaded `api/` folder

---

### Step 4: File Permissions

**Set correct permissions:**

```
Folders: 755 (rwxr-xr-x)
Files:   644 (rw-r--r--)
```

**How to set:**
1. Right-click on file/folder
2. Change Permissions
3. Enter code: 755 or 644
4. Click "Change Permissions"

---

### Step 5: Test on Production

1. **Clear browser cache:**
   ```
   Ctrl + Shift + Delete (Windows)
   Cmd + Shift + Delete (Mac)
   ```

2. **Visit website:**
   ```
   https://cybaemtech.net/License
   ```

3. **Test notification settings:**
   ```
   https://cybaemtech.net/License/notifications
   ```

4. **Open DevTools (F12):**
   - Network tab
   - Change settings → Save
   - Check request: `/api/index.php/notification-settings`
   - Status should be: **200 OK** ✅

---

## ❌ Files NOT Needed on cPanel

**Do NOT upload these to cPanel:**

```
❌ server/                  (Node.js backend - only for Replit)
❌ src/                     (Source files - already compiled)
❌ node_modules/            (Development dependencies)
❌ package.json             (Node.js configuration)
❌ package-lock.json        
❌ tsconfig.json            (TypeScript config)
❌ tsconfig.app.json
❌ tsconfig.node.json
❌ vite.config.ts           (Build config)
❌ eslint.config.js
❌ postcss.config.js
❌ tailwind.config.js
❌ .env                     (Environment variables)
❌ *.ts files               (TypeScript source)
❌ *.tsx files              (React TypeScript)
```

**Why?**
- cPanel uses **PHP backend** (api/ folder)
- Node.js server is **only for development** on Replit/localhost
- Frontend is **compiled to static files** (dist/)

---

## 🔄 How It Works on cPanel

### Architecture:

```
User Browser
    ↓
index.html (static HTML from dist/)
    ↓
assets/index-[hash].js (compiled JavaScript)
    ↓
fetchApi() function (automatically detects cPanel)
    ↓
/License/api/index.php/notification-settings
    ↓
PHP Backend (api/notification_settings.php)
    ↓
MySQL Database
    ↓
JSON Response back to browser
```

### Key Points:

1. **No Node.js on cPanel** - Only PHP runs
2. **Frontend is static** - Just HTML/CSS/JS files
3. **PHP handles all API requests** - via index.php router
4. **Database is MySQL** - same as development

---

## 🧹 Cleanup on cPanel (Optional)

If you previously uploaded Node.js files by mistake:

### Files to Delete from cPanel:

```bash
# Navigate to: public_html/License/

DELETE these if they exist:
- server/
- src/
- node_modules/
- package.json
- package-lock.json
- tsconfig*.json
- vite.config.ts
- *.ts files (except in api/)
- *.tsx files
```

### How to Delete:

1. cPanel File Manager
2. Navigate to `public_html/License/`
3. Select unwanted files/folders
4. Click "Delete"
5. Confirm deletion

**KEEP these:**
- ✅ index.html
- ✅ assets/
- ✅ api/
- ✅ .htaccess (if exists)

---

## ✅ Final Checklist

### Before Deployment:
- [x] Build completed (`npm run build`)
- [x] Frontend code fixed to use PHP backend
- [x] dist/ folder has latest build
- [ ] Downloaded dist/ from Replit
- [ ] Downloaded api/ from Replit (if updated)

### During Deployment:
- [ ] Logged into cPanel
- [ ] Backed up old files
- [ ] Uploaded index.html to public_html/License/
- [ ] Uploaded assets/ to public_html/License/
- [ ] Verified api/ folder exists
- [ ] Set correct permissions (755/644)

### After Deployment:
- [ ] Cleared browser cache
- [ ] Tested website loads
- [ ] Tested notification settings save
- [ ] Verified 200 OK in Network tab
- [ ] No console errors

---

## 🔍 Verification Commands

### Test Direct API:

```bash
# Test GET (should return JSON)
https://cybaemtech.net/License/api/index.php/notification-settings

# Expected response:
{
  "success": true,
  "data": {
    "email_notifications_enabled": true,
    "notification_days": [45, 30, 15, 7, 5, 1, 0],
    "notification_time": "09:00",
    "timezone": "UTC"
  }
}
```

### Test Frontend:

```bash
# Open in browser
https://cybaemtech.net/License/notifications

# DevTools → Console → Should see:
🌐 API Request: {
  endpoint: "/notification-settings",
  url: "/License/api/index.php/notification-settings",
  environment: "Production (cPanel)"
}
```

---

## 🆘 Troubleshooting

### Issue 1: White blank page

**Cause:** index.html not found or wrong location

**Fix:**
- Verify `public_html/License/index.html` exists
- Check file permissions (644)

### Issue 2: Assets not loading

**Cause:** assets/ folder missing or wrong path

**Fix:**
- Verify `public_html/License/assets/` folder exists
- Check folder permissions (755)
- Check file paths in index.html

### Issue 3: API calls fail

**Cause:** PHP backend not properly configured

**Fix:**
- Verify `api/index.php` exists
- Check database credentials in PHP files
- Test direct API URL (see verification above)

### Issue 4: 500 errors on save

**Cause:** Database connection or PHP errors

**Fix:**
- cPanel → Error Logs
- Check PHP error log for details
- Verify MySQL credentials

---

## 📊 File Size Reference

**Total upload size (approximate):**
- index.html: ~0.5 KB
- assets folder: ~1 MB
- api folder: already exists on cPanel

**Upload time:** 1-2 minutes on good connection

---

## 🎯 Summary

### What cPanel Needs:

1. **Frontend (Static Files):**
   - index.html
   - assets/ (CSS, JS, images)

2. **Backend (PHP Files):**
   - api/ (already on cPanel)

### What cPanel Does NOT Need:

- Node.js files
- Source code (.ts, .tsx)
- Development dependencies
- Build configuration

### How It Works:

```
cPanel = Static Frontend (HTML/JS) + PHP Backend + MySQL
Replit = Static Frontend (HTML/JS) + Node.js Backend + MySQL

Frontend automatically detects environment and uses correct backend!
```

---

**Created:** October 29, 2025  
**Status:** Ready for Deployment  
**Complexity:** Simple - just upload dist/ contents!  
**Time:** 5-10 minutes
