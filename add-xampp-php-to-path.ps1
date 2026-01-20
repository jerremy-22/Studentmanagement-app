# Script to add XAMPP PHP to Windows PATH
# Run this script as Administrator

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  XAMPP PHP PATH Configuration Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$phpPath = "C:\xampp\php"

# Check if XAMPP PHP exists
if (-not (Test-Path "$phpPath\php.exe")) {
    Write-Host "ERROR: PHP not found at $phpPath" -ForegroundColor Red
    Write-Host "Please make sure XAMPP is installed at C:\xampp\" -ForegroundColor Yellow
    exit 1
}

Write-Host "✓ Found PHP at: $phpPath" -ForegroundColor Green

# Check PHP version
try {
    $phpVersion = & "$phpPath\php.exe" -v | Select-Object -First 1
    Write-Host "✓ PHP Version: $phpVersion" -ForegroundColor Green
} catch {
    Write-Host "Warning: Could not determine PHP version" -ForegroundColor Yellow
}

Write-Host ""

# Get current system PATH
$currentPath = [Environment]::GetEnvironmentVariable("Path", [EnvironmentVariableTarget]::Machine)

# Check if already in PATH (handle null safely)
if ($currentPath -and $currentPath -like "*$phpPath*") {
    Write-Host "✓ PHP path is already in system PATH!" -ForegroundColor Green
    Write-Host ""
    Write-Host "If PHP still doesn't work, try:" -ForegroundColor Yellow
    Write-Host "  1. Restart your terminal" -ForegroundColor Yellow
    Write-Host "  2. Restart your computer" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Test with: php -v" -ForegroundColor Cyan
    exit 0
}

# Add to PATH
Write-Host "Adding PHP to system PATH..." -ForegroundColor Yellow
try {
    # Handle null or empty PATH to prevent malformed entries
    if ([string]::IsNullOrWhiteSpace($currentPath)) {
        $newPath = $phpPath
    } else {
        $newPath = $currentPath + ";$phpPath"
    }
    [Environment]::SetEnvironmentVariable("Path", $newPath, [EnvironmentVariableTarget]::Machine)
    Write-Host "✓ Successfully added PHP to PATH!" -ForegroundColor Green
    Write-Host ""
    Write-Host "IMPORTANT: You must restart your terminal for changes to take effect!" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Cyan
    Write-Host "  1. Close this terminal window" -ForegroundColor White
    Write-Host "  2. Open a new PowerShell/Command Prompt" -ForegroundColor White
    Write-Host "  3. Run: php -v" -ForegroundColor White
    Write-Host ""
} catch {
    Write-Host "ERROR: Failed to add PHP to PATH" -ForegroundColor Red
    Write-Host "Error: $_" -ForegroundColor Red
    Write-Host ""
    Write-Host "Make sure you're running PowerShell as Administrator!" -ForegroundColor Yellow
    Write-Host "Right-click PowerShell → Run as Administrator" -ForegroundColor Yellow
    exit 1
}
