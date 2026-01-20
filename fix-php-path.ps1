# PowerShell script to find and add PHP to PATH
# Run this script as Administrator

Write-Host "Searching for PHP installation..." -ForegroundColor Yellow

# Common PHP installation paths
$commonPaths = @(
    "C:\php",
    "C:\xampp\php",
    "C:\wamp\bin\php",
    "C:\laragon\bin\php",
    "C:\Program Files\PHP",
    "C:\Program Files (x86)\PHP"
)

$foundPhp = $null

# Check common paths
foreach ($path in $commonPaths) {
    if (Test-Path $path) {
        $phpExe = Join-Path $path "php.exe"
        if (Test-Path $phpExe) {
            $foundPhp = $path
            Write-Host "Found PHP at: $foundPhp" -ForegroundColor Green
            break
        }
    }
}

# If not found in common paths, search in subdirectories
if (-not $foundPhp) {
    Write-Host "Checking subdirectories..." -ForegroundColor Yellow
    foreach ($basePath in @("C:\xampp", "C:\wamp", "C:\laragon")) {
        if (Test-Path $basePath) {
            $phpDirs = Get-ChildItem -Path $basePath -Recurse -Filter "php.exe" -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($phpDirs) {
                $foundPhp = $phpDirs.DirectoryName
                Write-Host "Found PHP at: $foundPhp" -ForegroundColor Green
                break
            }
        }
    }
}

if (-not $foundPhp) {
    Write-Host "PHP not found in common locations." -ForegroundColor Red
    Write-Host "Please install PHP or manually add it to PATH." -ForegroundColor Red
    Write-Host "See PHP_PATH_FIX.md for instructions." -ForegroundColor Yellow
    exit 1
}

# Check if already in PATH
$currentPath = [Environment]::GetEnvironmentVariable("Path", [EnvironmentVariableTarget]::Machine)
# Handle null safely when checking if already in PATH
if ($currentPath -and $currentPath -like "*$foundPhp*") {
    Write-Host "PHP path is already in system PATH!" -ForegroundColor Green
    Write-Host "Try restarting your terminal and run: php -v" -ForegroundColor Yellow
    exit 0
}

# Add to PATH
Write-Host "Adding PHP to system PATH..." -ForegroundColor Yellow
try {
    # Handle null or empty PATH to prevent malformed entries
    if ([string]::IsNullOrWhiteSpace($currentPath)) {
        $newPath = $foundPhp
    } else {
        $newPath = $currentPath + ";$foundPhp"
    }
    [Environment]::SetEnvironmentVariable("Path", $newPath, [EnvironmentVariableTarget]::Machine)
    Write-Host "Successfully added PHP to PATH!" -ForegroundColor Green
    Write-Host "Please restart your terminal and run: php -v" -ForegroundColor Yellow
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
    Write-Host "Make sure you're running PowerShell as Administrator!" -ForegroundColor Red
    exit 1
}
