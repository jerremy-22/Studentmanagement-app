# Complete PHP Installation Guide for Windows

## ✅ Good News: PHP is Already Installed!

You have **XAMPP** installed with PHP at: `C:\xampp\php\`

Your Laravel project requires **PHP ^8.2**, and XAMPP includes PHP 8.x, so you're all set!

## The Problem: PHP is Not in PATH

PHP is installed but Windows can't find it because it's not in your system PATH. Here's how to fix it:

---

## 🚀 Quick Fix: Add XAMPP PHP to PATH

### Method 1: Using PowerShell (Recommended - Fastest)

1. **Open PowerShell as Administrator:**
   - Press `Win + X`
   - Select "Windows PowerShell (Admin)" or "Terminal (Admin)"

2. **Run this command:**
   ```powershell
   [Environment]::SetEnvironmentVariable("Path", $env:Path + ";C:\xampp\php", [EnvironmentVariableTarget]::Machine)
   ```

3. **Restart your terminal** (close and reopen PowerShell/Command Prompt)

4. **Verify it works:**
   ```powershell
   php -v
   ```

You should see PHP version information!

---

### Method 2: Using GUI (Visual Method)

1. **Open System Properties:**
   - Press `Win + R`
   - Type `sysdm.cpl` and press Enter
   - OR Right-click "This PC" → Properties → Advanced system settings

2. **Open Environment Variables:**
   - Click the "Environment Variables" button at the bottom

3. **Edit PATH:**
   - Under "System variables" section, find and select "Path"
   - Click "Edit"

4. **Add PHP Path:**
   - Click "New"
   - Type: `C:\xampp\php`
   - Click "OK" on all dialogs

5. **Restart your terminal** and test:
   ```powershell
   php -v
   ```

---

## 📋 Verify Your Setup

After adding PHP to PATH, verify everything works:

```powershell
# Check PHP version
php -v

# Check PHP configuration
php --ini

# Navigate to your Laravel project
cd C:\Users\owner\Documents\studentmanagement-app

# Test Laravel
php artisan --version
```

---

## 🔧 If You Need to Install PHP Fresh

If you don't have XAMPP or want a standalone PHP installation:

### Option 1: Install PHP Manually (Recommended for Development)

1. **Download PHP:**
   - Visit: https://windows.php.net/download/
   - Download the latest **PHP 8.2+** Thread Safe ZIP package
   - Choose the **x64** version for 64-bit Windows

2. **Extract PHP:**
   - Create folder: `C:\php`
   - Extract the ZIP contents to `C:\php`

3. **Configure PHP:**
   - Copy `php.ini-development` to `php.ini`
   - Edit `php.ini` and uncomment these extensions:
     ```
     extension=curl
     extension=fileinfo
     extension=gd
     extension=mbstring
     extension=mysqli
     extension=openssl
     extension=pdo_mysql
     extension=zip
     ```

4. **Add to PATH:**
   - Follow Method 1 or Method 2 above, but use `C:\php` instead of `C:\xampp\php`

### Option 2: Use XAMPP (Easiest - Already Installed!)

✅ **You already have this!** Just add it to PATH (see Quick Fix above).

XAMPP includes:
- PHP 8.x
- Apache Web Server
- MySQL Database
- phpMyAdmin

### Option 3: Use Laragon (Great for Laravel Development)

1. Download from: https://laragon.org/
2. Install Laragon
3. PHP will be at: `C:\laragon\bin\php\php[version]\`
4. Add that path to your system PATH

### Option 4: Use Chocolatey (Package Manager)

If you have Chocolatey installed:

```powershell
choco install php
```

This automatically adds PHP to PATH.

---

## 📦 Required PHP Extensions for Laravel

Your Laravel project needs these PHP extensions. Check if they're enabled:

```powershell
php -m
```

Required extensions:
- ✅ **curl** - HTTP requests
- ✅ **fileinfo** - File type detection
- ✅ **mbstring** - Multibyte string handling
- ✅ **openssl** - Encryption
- ✅ **pdo** - Database abstraction
- ✅ **pdo_mysql** - MySQL database support
- ✅ **tokenizer** - Code parsing
- ✅ **xml** - XML processing
- ✅ **zip** - Archive handling

If any are missing, edit `php.ini` and uncomment the corresponding `extension=` line.

---

## 🎯 Next Steps After PHP Setup

1. **Install Composer** (PHP dependency manager):
   - Download: https://getcomposer.org/download/
   - Run the installer
   - Verify: `composer --version`

2. **Install Laravel Dependencies:**
   ```powershell
   cd C:\Users\owner\Documents\studentmanagement-app
   composer install
   ```

3. **Set up Environment:**
   ```powershell
   # Copy environment file
   copy .env.example .env
   
   # Generate application key
   php artisan key:generate
   ```

4. **Run Migrations:**
   ```powershell
   php artisan migrate
   ```

5. **Start Development Server:**
   ```powershell
   php artisan serve
   ```

---

## 🐛 Troubleshooting

### PHP Still Not Recognized After Adding to PATH

1. **Restart your terminal** - PATH changes require a new terminal session
2. **Restart your computer** - Sometimes needed for system-wide PATH changes
3. **Check PATH was added correctly:**
   ```powershell
   $env:Path -split ';' | Select-String "php"
   ```

### Wrong PHP Version

If you have multiple PHP installations, check which one is being used:

```powershell
# See which PHP is being used
where.exe php

# See PHP version
php -v
```

### Extension Not Found

If Laravel complains about missing extensions:

1. Edit `php.ini` (usually at `C:\xampp\php\php.ini`)
2. Find the extension line (e.g., `;extension=curl`)
3. Remove the semicolon: `extension=curl`
4. Restart your web server (if using Apache)

---

## 📚 Additional Resources

- **PHP Official Docs:** https://www.php.net/manual/en/install.windows.php
- **Laravel Docs:** https://laravel.com/docs
- **XAMPP Docs:** https://www.apachefriends.org/docs/

---

## ✅ Quick Checklist

- [ ] PHP is installed (✅ You have XAMPP)
- [ ] PHP is added to system PATH
- [ ] PHP version is 8.2+ (check with `php -v`)
- [ ] Required extensions are enabled
- [ ] Composer is installed
- [ ] Laravel dependencies are installed
- [ ] `.env` file is configured
- [ ] Application key is generated

---

**Need help?** Check the error message and refer to the Troubleshooting section above!
