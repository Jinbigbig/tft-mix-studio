# TFT-Mix-Studio post-run cleanup
# Usage: powershell -NoProfile -ExecutionPolicy Bypass -File tools\cleanup.ps1
# Deletes only this project's agreed temporary artifacts; never touches library/stems/pages/user files.
$ErrorActionPreference = 'SilentlyContinue'
$root = Split-Path -Parent $PSScriptRoot

function Get-SizeMB($items) {
    $sum = 0
    foreach ($i in $items) {
        if (Test-Path -LiteralPath $i.FullName -PathType Leaf) { $sum += $i.Length }
        elseif (Test-Path -LiteralPath $i.FullName -PathType Container) {
            $sum += (Get-ChildItem -LiteralPath $i.FullName -Recurse -File -Force | Measure-Object Length -Sum).Sum
        }
    }
    return [math]::Round(($sum / 1MB), 2)
}

$targets = @()
# 1) project-local temp directories
foreach ($name in @('_tmp', 'tmp', '.cache', '_scratch', 'test-output')) {
    $p = Join-Path $root $name
    if (Test-Path -LiteralPath $p) { $targets += Get-Item -LiteralPath $p -Force }
}
# 2) project-local temp files
$targets += Get-ChildItem -LiteralPath $root -File -Force | Where-Object { $_.Name -match '^_tmp|\.tmp$|\.log$|^shot.*\.png$' }

$before = Get-SizeMB $targets
if ($targets.Count -eq 0) {
    Write-Host '[cleanup] No temporary artifacts in the project directory.'
} else {
    foreach ($t in $targets) {
        Remove-Item -LiteralPath $t.FullName -Recurse -Force
        Write-Host ("[cleanup] Removed {0}" -f $t.FullName)
    }
    Write-Host ("[cleanup] Freed about {0} MB" -f $before)
}

# 3) temp browser profiles created by this project's tests (only matching prefixes)
foreach ($pat in @('tft-mix-studio-*', 'tft-stage-edge-*')) {
    Get-ChildItem -LiteralPath $env:TEMP -Directory -Force -Filter $pat | ForEach-Object {
        $sz = Get-SizeMB @($_)
        Remove-Item -LiteralPath $_.FullName -Recurse -Force
        Write-Host ("[cleanup] Removed temp browser profile {0} ({1} MB)" -f $_.Name, $sz)
    }
}

# 4) report pip cache (do not delete the user's global pip cache here)
$pipCache = Join-Path $env:LOCALAPPDATA 'pip\cache'
if (Test-Path -LiteralPath $pipCache) {
    $sz = Get-SizeMB @(Get-Item -LiteralPath $pipCache)
    Write-Host ("[cleanup] pip cache still uses {0} MB; run 'python -m pip cache purge' to release it if needed." -f $sz)
}

Write-Host '[cleanup] Done. Library, stems and pages were not modified.'
