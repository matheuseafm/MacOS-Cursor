# MacOS Cursors Installer for Windows
# Installs macOS-style cursors on Windows by copying cursor files and updating the registry.

# Auto-elevate to Administrator if not already elevated
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host "Requesting administrator privileges..." -ForegroundColor Yellow
    Start-Process powershell.exe -ArgumentList "-ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

$ErrorActionPreference = "Stop"

$srcDir  = Join-Path $PSScriptRoot "MacOS"
$destDir = "C:\Windows\Cursors"

# Verify source folder exists
if (-not (Test-Path $srcDir)) {
    Write-Host "ERROR: Source folder not found: $srcDir" -ForegroundColor Red
    Write-Host "Make sure the 'MacOS' folder is in the same directory as this script." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "======================================" -ForegroundColor Cyan
Write-Host "   MacOS Cursors Installer for Windows" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

# Copy cursor files to Windows Cursors directory
Write-Host "Copying cursor files to $destDir ..." -ForegroundColor Yellow
Copy-Item -Path "$srcDir\*" -Destination $destDir -Force
Write-Host "  Done." -ForegroundColor Green

# Registry path for cursor scheme
$regPath = "HKCU:\Control Panel\Cursors"

Write-Host "Configuring Windows registry..." -ForegroundColor Yellow

# Set scheme name
Set-ItemProperty -Path $regPath -Name "(Default)" -Value "MacOS Cursors"

# Map each cursor file to its Windows registry key
$cursorMap = @{
    "Arrow"       = "Normal Select.cur"
    "Help"        = "Help Select.cur"
    "AppStarting" = "Working In Background.ani"
    "Wait"        = "Busy.ani"
    "Crosshair"   = "Precision Select.cur"
    "IBeam"       = "Text Select.cur"
    "NWPen"       = "Handwriting.cur"
    "No"          = "Unavailable.cur"
    "SizeNS"      = "Vertical Resize.cur"
    "SizeWE"      = "Horizontal Resize.cur"
    "SizeNWSE"    = "Diagonal Resize 1.cur"
    "SizeNESW"    = "Diagonal Resize 2.cur"
    "SizeAll"     = "Move.cur"
    "UpArrow"     = "Alternate Select.cur"
    "Hand"        = "Link Select.cur"
    "Pin"         = "Location Select.cur"
    "Person"      = "Person Select.cur"
}

foreach ($key in $cursorMap.Keys) {
    $filePath = Join-Path $destDir $cursorMap[$key]
    Set-ItemProperty -Path $regPath -Name $key -Value $filePath
}

Write-Host "  Done." -ForegroundColor Green

# Apply changes immediately using WinAPI SystemParametersInfo (SPI_SETCURSORS = 0x0057)
Write-Host "Applying cursor changes..." -ForegroundColor Yellow

$signature = @'
[DllImport("user32.dll", EntryPoint = "SystemParametersInfo")]
public static extern bool SystemParametersInfo(uint uiAction, uint uiParam, IntPtr pvParam, uint fWinIni);
'@

Add-Type -MemberDefinition $signature -Name WinAPI -Namespace CursorInstaller -PassThru | Out-Null
[CursorInstaller.WinAPI]::SystemParametersInfo(0x0057, 0, [IntPtr]::Zero, 3) | Out-Null

Write-Host "  Done." -ForegroundColor Green
Write-Host ""
Write-Host "MacOS cursors installed successfully!" -ForegroundColor Green
Write-Host "Your cursor should now look like macOS." -ForegroundColor Cyan
Write-Host ""
Write-Host "To revert, go to: Settings > Bluetooth & devices > Mouse > Additional mouse settings > Pointers" -ForegroundColor Gray
Write-Host "Then select the 'Windows Default' scheme and click OK." -ForegroundColor Gray
Write-Host ""
Read-Host "Press Enter to exit"
