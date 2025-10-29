# 📦 cPanel Deployment Package - Simple Hindi Guide

## 🎯 Ek Baar Mein Samjho

### Replit Par (Development):
```
┌─────────────────────────────────────┐
│  Frontend (React/TypeScript)        │
│  ↓ compile hota hai ↓               │
│  dist/ folder (HTML/CSS/JS)         │
└─────────────────────────────────────┘
           ↓
┌─────────────────────────────────────┐
│  Backend Options:                   │
│  1. Node.js (server/) ← Replit par  │
│  2. PHP (api/) ← cPanel par         │
└─────────────────────────────────────┘
```

### cPanel Par (Production):
```
┌─────────────────────────────────────┐
│  Sirf Ye Chahiye:                   │
│  1. dist/ folder ka content         │
│  2. api/ folder (PHP backend)       │
│                                     │
│  Node.js NAHI CHAHIYE! ❌           │
└─────────────────────────────────────┘
```

---

## 📂 File Structure Comparison

### ❌ Replit (Full Project):
```
license-procurement-system/
├── src/                    ← React source code
├── server/                 ← Node.js backend (ONLY for Replit)
├── api/                    ← PHP backend (for cPanel)
├── dist/                   ← Built frontend files
├── node_modules/           ← Dependencies
├── package.json           
└── vite.config.ts         
```

### ✅ cPanel (Upload Ye):
```
public_html/License/
├── index.html             ← From dist/
├── assets/                ← From dist/assets/
└── api/                   ← PHP files only
```

---

## 🚀 Simple 3-Step Deployment

### Step 1: Files Taiyar Karo (Replit Par)

**Download karo sirf ye 2 cheezein:**

1. **dist/ folder:**
   ```
   Files tab → dist/ → Right-click → Download as ZIP
   ```

2. **api/ folder (if needed):**
   ```
   Files tab → api/ → Right-click → Download as ZIP
   ```

### Step 2: cPanel Par Upload Karo

**Login:**
```
https://cybaemtech.net:2083
```

**Navigate:**
```
File Manager → public_html → License
```

**Upload:**
1. Extract `dist.zip` on computer
2. Upload files from `dist/` folder:
   - ✅ index.html
   - ✅ assets/ folder (complete)

**Result:**
```
License/
├── index.html       (NEW)
├── assets/          (NEW)
└── api/             (already there)
```

### Step 3: Test Karo

```
https://cybaemtech.net/License/notifications
```

Settings save karo → Success! ✅

---

## 🧹 Cleanup - Node.js Files Remove Karo

Agar aapne galti se ye files upload kar di hain, to delete karo:

### cPanel File Manager Mein Jao:
```
public_html/License/
```

### Delete Karo (if exist):

```bash
❌ DELETE:
├── server/                 (Node.js backend)
├── src/                    (Source code)
├── node_modules/           (Heavy folder - 100+ MB)
├── package.json
├── package-lock.json
├── tsconfig.json
├── vite.config.ts
├── .env
└── Any .ts or .tsx files
```

### Keep Karo:

```bash
✅ KEEP:
├── index.html
├── assets/
├── api/
└── .htaccess (if exists)
```

---

## 🎯 Final Structure (cPanel):

```
public_html/License/
│
├── index.html                           ← Frontend entry
│   (size: ~0.5 KB)
│
├── assets/                              ← Frontend assets
│   ├── index-DZrA6aw6.js               (~825 KB)
│   ├── index-C69cFMuD.css              (~55 KB)
│   └── Logo-BJF_aLNG.png               (~117 KB)
│   Total: ~1 MB
│
└── api/                                 ← PHP Backend
    ├── index.php                        ← Main router
    ├── notification_settings.php        ← Your fixed file
    ├── login.php
    ├── currencies.php
    ├── controllers/
    ├── config/
    ├── middleware/
    ├── notifications/
    └── utils/
```

**Total size: ~1-2 MB** (bahut chota!)

---

## 📊 Quick Reference

| File/Folder | cPanel Par Chahiye? | Purpose |
|-------------|---------------------|---------|
| `index.html` | ✅ YES | Main page |
| `assets/` | ✅ YES | CSS, JS, images |
| `api/` | ✅ YES | PHP backend |
| `.htaccess` | ✅ YES (if exists) | Apache config |
| `server/` | ❌ NO | Node.js (Replit only) |
| `src/` | ❌ NO | Source code (already built) |
| `node_modules/` | ❌ NO | Development only |
| `package.json` | ❌ NO | Node.js config |
| `*.ts` files | ❌ NO | TypeScript (already compiled) |

---

## 🔧 Backend Connection

### Development (Replit):
```javascript
Frontend → fetchApi('/notification-settings')
         ↓
Environment: Development
         ↓
URL: /api/notification-settings
         ↓
Node.js Server (port 8000)
```

### Production (cPanel):
```javascript
Frontend → fetchApi('/notification-settings')
         ↓
Environment: Production (cybaemtech.net)
         ↓
URL: /License/api/index.php/notification-settings
         ↓
PHP Backend
```

**Automatic hai! Code khud detect karta hai!** ✨

---

## ✅ Deployment Checklist

### Pre-Deployment:
- [x] Build completed (npm run build)
- [x] Frontend fixed to auto-detect environment
- [x] dist/ folder ready

### Download:
- [ ] dist/ folder download kiya
- [ ] Files extract kiye

### Upload:
- [ ] cPanel login kiya
- [ ] License folder khola
- [ ] Old files backup liye
- [ ] index.html upload kiya
- [ ] assets/ folder upload kiya

### Cleanup (optional):
- [ ] Old Node.js files delete kiye
- [ ] Unnecessary files hataye

### Testing:
- [ ] Browser cache clear kiya
- [ ] Website load ho rahi hai
- [ ] Notification settings kaam kar rahe hain
- [ ] Console mein no errors

---

## 🎉 Summary

### Kya Upload Karna Hai:
```
dist/index.html     → License/index.html
dist/assets/        → License/assets/
(api/ already hai)
```

### Kya Remove Karna Hai:
```
server/            ← Node.js (not needed)
src/               ← Source (already built)
node_modules/      ← Dependencies (development only)
package.json       ← Config (not needed)
```

### Total Upload:
- **Size:** 1-2 MB only
- **Time:** 2-3 minutes
- **Files:** index.html + assets folder

---

## 💡 Key Points

1. ✅ **cPanel = PHP backend** (api/ folder)
2. ✅ **Frontend = Static files** (dist/ folder)
3. ❌ **No Node.js on cPanel** (server/ not needed)
4. ✨ **Automatic detection** (code khud environment detect karta hai)

---

**Bas itna hi! Simple hai! 🚀**
