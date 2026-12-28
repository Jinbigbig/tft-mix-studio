# Hidden launcher for TFT Mix Stage: starts local server if needed, then opens the page.
param([switch]$NoOpen)
$ErrorActionPreference = 'SilentlyContinue'
$root = Split-Path -Parent $PSScriptRoot
$port = 8765
$url = "http://127.0.0.1:$port/stage.html"

function Test-Up {
    try { $r = Invoke-WebRequest -UseBasicParsing -TimeoutSec 2 $url; return ($r.StatusCode -eq 200) } catch { return $false }
}

if (-not (Test-Up)) {
    $py = $null
    $cand = Join-Path $env:USERPROFILE '.dsh\dsh-runtimes\dsh-primary-runtime\dependencies\python\python.exe'
    if (Test-Path -LiteralPath $cand) { $py = $cand }
    if (-not $py) {
        foreach ($p in (Get-Command python -All -ErrorAction SilentlyContinue)) {
            if ($p.Source -and $p.Source -notmatch 'WindowsApps') {
                & $p.Source -c "import sys" 2>$null
                if ($LASTEXITCODE -eq 0) { $py = $p.Source; break }
            }
        }
    }
    if ($py) {
        Start-Process -FilePath $py -ArgumentList @((Join-Path $root 'serve.py'), $port) -WorkingDirectory $root -WindowStyle Hidden
    } else {
        Start-Process -FilePath 'powershell.exe' -ArgumentList @('-NoProfile','-ExecutionPolicy','Bypass','-File',(Join-Path $root 'tools\serve.ps1'),'-Port',$port) -WorkingDirectory $root -WindowStyle Hidden
    }
    for ($i = 0; $i -lt 60 -and -not (Test-Up); $i++) { Start-Sleep -Milliseconds 300 }
}
if (-not $NoOpen) { Start-Process $url }
