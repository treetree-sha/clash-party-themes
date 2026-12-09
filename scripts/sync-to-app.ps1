[CmdletBinding()]
param(
    [string]$AppThemesDir = (Join-Path $env:APPDATA "mihomo-party\themes")
)

$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $PSScriptRoot
$SourceDir = Join-Path $RepoRoot "themes"

if (-not (Test-Path -LiteralPath $SourceDir)) {
    throw "Themes directory not found: $SourceDir"
}

if (-not (Test-Path -LiteralPath $AppThemesDir)) {
    New-Item -ItemType Directory -Path $AppThemesDir -Force | Out-Null
}

$Files = Get-ChildItem -LiteralPath $SourceDir -Filter "*.css" -File
if ($Files.Count -eq 0) {
    Write-Host "No .css theme files found in $SourceDir" -ForegroundColor Yellow
    exit 0
}

foreach ($File in $Files) {
    $Dest = Join-Path $AppThemesDir $File.Name
    Copy-Item -LiteralPath $File.FullName -Destination $Dest -Force
    Write-Host "[Synced] $($File.Name) -> $Dest" -ForegroundColor Green
}

Write-Host "`nDone ($($Files.Count) theme(s)). Re-select the theme in Clash Party to reload." -ForegroundColor Cyan
