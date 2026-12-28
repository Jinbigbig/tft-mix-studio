# Minimal static file server for TFT-Mix-Studio (no Python required).
# Usage: powershell -NoProfile -ExecutionPolicy Bypass -File tools\serve.ps1 -Port 8765
param([int]$Port = 8765)
$ErrorActionPreference = 'SilentlyContinue'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$mime = @{
  '.html'='text/html; charset=utf-8'; '.htm'='text/html; charset=utf-8'; '.js'='application/javascript; charset=utf-8';
  '.css'='text/css; charset=utf-8'; '.json'='application/json; charset=utf-8'; '.ogg'='audio/ogg';
  '.mp3'='audio/mpeg'; '.wav'='audio/wav'; '.png'='image/png'; '.jpg'='image/jpeg'; '.jpeg'='image/jpeg';
  '.svg'='image/svg+xml'; '.ico'='image/x-icon'; '.md'='text/plain; charset=utf-8'; '.txt'='text/plain; charset=utf-8'
}
$listener = New-Object System.Net.Sockets.TcpListener([System.Net.IPAddress]::Loopback, $Port)
$listener.Start()
Write-Host ("TFT-Mix-Studio server: http://127.0.0.1:{0}/stage.html" -f $Port)
while ($true) {
  $client = $listener.AcceptTcpClient()
  try {
    $client.ReceiveTimeout = 3000; $client.SendTimeout = 10000
    $stream = $client.GetStream()
    $reader = New-Object System.IO.StreamReader($stream, [System.Text.Encoding]::ASCII, $false, 8192, $true)
    $requestLine = $reader.ReadLine()
    while ($true) { $line = $reader.ReadLine(); if ([string]::IsNullOrEmpty($line)) { break } }
    if (-not $requestLine) { $client.Close(); continue }
    $parts = $requestLine.Split(' ')
    $method = $parts[0]; $urlPath = if ($parts.Length -gt 1) { $parts[1] } else { '/' }
    if ($method -ne 'GET' -and $method -ne 'HEAD') {
      $body = [System.Text.Encoding]::UTF8.GetBytes('Method Not Allowed')
      $hdr = "HTTP/1.1 405 Method Not Allowed`r`nContent-Length: $($body.Length)`r`nConnection: close`r`n`r`n"
      $hb = [System.Text.Encoding]::ASCII.GetBytes($hdr); $stream.Write($hb,0,$hb.Length); $stream.Write($body,0,$body.Length); $client.Close(); continue
    }
    $urlPath = $urlPath.Split('?')[0]
    $rel = [System.Uri]::UnescapeDataString($urlPath).TrimStart('/')
    if ([string]::IsNullOrEmpty($rel)) { $rel = 'stage.html' }
    $rel = $rel -replace '/', '\'
    $full = [System.IO.Path]::GetFullPath((Join-Path $root $rel))
    if (-not $full.StartsWith($root + '\', [System.StringComparison]::OrdinalIgnoreCase)) {
      $body = [System.Text.Encoding]::UTF8.GetBytes('Forbidden')
      $hdr = "HTTP/1.1 403 Forbidden`r`nContent-Length: $($body.Length)`r`nConnection: close`r`n`r`n"
      $hb = [System.Text.Encoding]::ASCII.GetBytes($hdr); $stream.Write($hb,0,$hb.Length); $stream.Write($body,0,$body.Length); $client.Close(); continue
    }
    if (Test-Path -LiteralPath $full -PathType Container) { $full = Join-Path $full 'index.html' }
    if (-not (Test-Path -LiteralPath $full -PathType Leaf)) {
      $body = [System.Text.Encoding]::UTF8.GetBytes('Not Found')
      $hdr = "HTTP/1.1 404 Not Found`r`nContent-Length: $($body.Length)`r`nConnection: close`r`n`r`n"
      $hb = [System.Text.Encoding]::ASCII.GetBytes($hdr); $stream.Write($hb,0,$hb.Length); $stream.Write($body,0,$body.Length); $client.Close(); continue
    }
    $ext = [System.IO.Path]::GetExtension($full).ToLower()
    $ct = if ($mime.ContainsKey($ext)) { $mime[$ext] } else { 'application/octet-stream' }
    $data = [System.IO.File]::ReadAllBytes($full)
    $hdr = "HTTP/1.1 200 OK`r`nContent-Type: $ct`r`nContent-Length: $($data.Length)`r`nCache-Control: no-store`r`nConnection: close`r`n`r`n"
    $hb = [System.Text.Encoding]::ASCII.GetBytes($hdr)
    $stream.Write($hb,0,$hb.Length)
    if ($method -eq 'GET') { $stream.Write($data,0,$data.Length) }
    $stream.Flush(); $client.Close()
  } catch { try { $client.Close() } catch {} }
}
