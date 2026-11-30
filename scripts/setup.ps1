# PixelPub setup for Windows (PowerShell).
# Puts your Gno address into every file that needs it.
#
# Usage (from the project folder):
#   powershell -ExecutionPolicy Bypass -File scripts\setup.ps1 -Address g1yourAddressHere

param(
    [Parameter(Mandatory = $true)]
    [string]$Address
)

$Address = $Address.Trim()
if ($Address -notmatch '^g1[0-9a-z]{38}$') {
    Write-Host "That does not look like a Gno address (g1 followed by 38 lowercase letters/numbers)." -ForegroundColor Red
    Write-Host "Run 'gnokey list' to see your address." -ForegroundColor Yellow
    exit 1
}

$root = Split-Path -Parent $PSScriptRoot
$files = @(
    "realm\gnomod.toml",
    "realm\config.gno",
    "frontend\index.html",
    "README.md"
)

# UTF-8 without BOM, so the Gno parser and TOML reader stay happy.
$utf8NoBom = New-Object System.Text.UTF8Encoding $false

foreach ($f in $files) {
    $path = Join-Path $root $f
    if (-not (Test-Path $path)) { continue }
    $text = [System.IO.File]::ReadAllText($path, $utf8NoBom)
    if ($text.Contains("YOUR_G1_ADDRESS")) {
        $text = $text.Replace("YOUR_G1_ADDRESS", $Address)
        [System.IO.File]::WriteAllText($path, $text, $utf8NoBom)
        Write-Host "updated $f" -ForegroundColor Green
    } else {
        Write-Host "skipped $f (already set)" -ForegroundColor DarkGray
    }
}

Write-Host ""
Write-Host "Done. Your realm path is: gno.land/r/$Address/pixelpub" -ForegroundColor Cyan
