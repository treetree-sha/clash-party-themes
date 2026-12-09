[CmdletBinding()]
param(
    [string[]]$Name,
    [string]$AppThemesDir = (Join-Path $env:APPDATA "mihomo-party\themes")
)

$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $PSScriptRoot
$DestDir = Join-Path $RepoRoot "themes"

if (-not (Test-Path -LiteralPath $AppThemesDir)) {
    throw "Clash Party themes directory not found: $AppThemesDir"
}

if (-not (Test-Path -LiteralPath $DestDir)) {
    New-Item -ItemType Directory -Path $DestDir -Force | Out-Null
}

if ($Name -and $Name.Count -gt 0) {
    $Targets = $Name
} else {
    $Targets = (Get-ChildItem -LiteralPath $DestDir -Filter "*.css" -File).Name
}

if (-not $Targets -or $Targets.Count -eq 0) {
    Write-Host "No tracked theme files found. Specify -Name <file.css> to import a new theme." -ForegroundColor Yellow
    exit 0
}

$Count = 0
foreach ($FileName in $Targets) {
    if (-not $FileName.EndsWith(".css")) {
        $FileName = "$FileName.css"
    }
    $Src = Join-Path $AppThemesDir $FileName
    if (-not (Test-Path -LiteralPath $Src)) {
        Write-Warning "Not found in app themes dir: $Src"
        continue
    }
    $Dest = Join-Path $DestDir $FileName
    Copy-Item -LiteralPath $Src -Destination $Dest -Force
    Write-Host "[Pulled] $Src -> $Dest" -ForegroundColor Green
    $Count++
}

Write-Host "`nDone ($Count theme(s)). Run 'git status' / 'git diff' to review changes." -ForegroundColor Cyan
