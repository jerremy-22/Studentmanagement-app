# How to Fix "PHP is not recognized" Error on Windows

This error occurs when PHP is not added to your system's PATH environment variable. Here are the steps to fix it:

## Step 1: Find Your PHP Installation

PHP might be installed in one of these common locations:
- `C:\php\`
- `C:\xampp\php\`
- `C:\wamp\bin\php\php[version]\`
- `C:\laragon\bin\php\php[version]\`
- `C:\Program Files\PHP\`
- Or check if you have XAMPP, WAMP, Laragon, or similar installed

## Step 2: Add PHP to PATH (Method 1 - GUI)

1. **Open System Properties:**
   - Press `Win + R` to open Run dialog
   - Type `sysdm.cpl` and press Enter
   - OR Right-click "This PC" → Properties → Advanced system settings

2. **Edit Environment Variables:**
   - Click "Environment Variables" button
   - Under "System variables" (or "User variables"), find and select "Path"
   - Click "Edit"

3. **Add PHP Path:**
   - Click "New"
   - Enter the path to your PHP folder (e.g., `C:\php` or `C:\xampp\php`)
   - Click "OK" on all dialogs

4. **Restart PowerShell/Terminal:**
   - Close and reopen your PowerShell or Command Prompt
   - Test with: `php -v`

## Step 2: Add PHP to PATH (Method 2 - PowerShell)

Run PowerShell **as Administrator** and execute:

```powershell
# Replace C:\php with your actual PHP installation path
$phpPath = "C:\php"
[Environment]::SetEnvironmentVariable("Path", $env:Path + ";$phpPath", [EnvironmentVariableTarget]::Machine)
```

Then restart your terminal.

## Step 3: Verify PHP Installation

After adding to PATH, verify it works:

```powershell
php -v
```

You should see PHP version information.

## If PHP is Not Installed

If PHP is not installed, you have several options:

### Option 1: Install PHP Manually
1. Download PHP from https://windows.php.net/download/
2. Extract to `C:\php`
3. Add `C:\php` to PATH (see Step 2 above)

### Option 2: Use XAMPP
1. Download XAMPP from https://www.apachefriends.org/
2. Install it (PHP will be at `C:\xampp\php`)
3. Add `C:\xampp\php` to PATH

### Option 3: Use Laragon
1. Download Laragon from https://laragon.org/
2. Install it (PHP will be in `C:\laragon\bin\php\php[version]`)
3. Add the PHP folder to PATH

## Quick Test

After fixing PATH, test in your Laravel project:

```powershell
cd C:\Users\owner\Documents\studentmanagement-app
php artisan --version
```

If you see the Laravel version, PHP is working correctly!
