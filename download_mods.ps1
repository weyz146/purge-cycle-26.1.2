<#
.SYNOPSIS
  Purge Cycle SMP (Fabric 26.1.2) - Автоскачивание всех модов без Python (Windows PowerShell)
.EXAMPLE
  .\download_mods.ps1          # Собирает .\client\ (35 модов + конфиги + датапак)
  .\download_mods.ps1 -Server  # Собирает .\server\ (19 серверных модов + конфиги + датапак)
#>
param(
    [switch]$Server
)

$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression.FileSystem

$Root = $PSScriptRoot
$Mrpack = Join-Path $Root "Purge-Cycle-26.1.2-v1.0.mrpack"
if (-not (Test-Path $Mrpack)) {
    Write-Error "Файл Purge-Cycle-26.1.2-v1.0.mrpack не найден рядом со скриптом!"
    exit 1
}

$Target = Join-Path $Root ($(if ($Server) { "server" } else { "client" }))
New-Item -ItemType Directory -Force -Path $Target | Out-Null

$zip = [System.IO.Compression.ZipFile]::OpenRead($Mrpack)
try {
    $idxEntry = $zip.GetEntry("modrinth.index.json")
    $reader = New-Object System.IO.StreamReader($idxEntry.Open(), [System.Text.Encoding]::UTF8)
    $index = $reader.ReadToEnd() | ConvertFrom-Json
    $reader.Close()

    foreach ($entry in $zip.Entries) {
        if ($entry.FullName.StartsWith("overrides/") -and -not $entry.FullName.EndsWith("/")) {
            $rel = $entry.FullName.Substring("overrides/".Length)
            $outPath = Join-Path $Target $rel
            New-Item -ItemType Directory -Force -Path (Split-Path $outPath) | Out-Null
            [System.IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $outPath, $true)
        }
    }
} finally {
    $zip.Dispose()
}

$entries = $index.files
if ($Server) {
    $entries = $entries | Where-Object { $_.env.server -ne "unsupported" }
}

$mode = if ($Server) { "SERVER" } else { "CLIENT" }
Write-Host "=== PURGE CYCLE SMP 26.1.2 ($mode) ===" -ForegroundColor Yellow
Write-Host "Папка назначения: $Target"
Write-Host "Скачивание $($entries.Count) модов с Modrinth CDN..."

$headers = @{ "User-Agent" = "PurgeCycleInstaller/1.0" }
$i = 0
foreach ($e in $entries) {
    $i++
    $dest = Join-Path $Target $e.path
    New-Item -ItemType Directory -Force -Path (Split-Path $dest) | Out-Null
    $expected = $e.hashes.sha512.ToLower()

    if (Test-Path $dest) {
        $cur = (Get-FileHash -Path $dest -Algorithm SHA512).Hash.ToLower()
        if ($cur -eq $expected) {
            Write-Host "  [$i/$($entries.Count)] [кэш] $(Split-Path $dest -Leaf)" -ForegroundColor DarkGray
            continue
        }
    }

    $url = $e.downloads[0]
    Invoke-WebRequest -Uri $url -OutFile $dest -Headers $headers -UseBasicParsing
    $actual = (Get-FileHash -Path $dest -Algorithm SHA512).Hash.ToLower()
    if ($actual -ne $expected) {
        Remove-Item -Force $dest
        throw "Ошибка SHA-512 для файла $(Split-Path $dest -Leaf)"
    }
    Write-Host "  [$i/$($entries.Count)] OK $(Split-Path $dest -Leaf)" -ForegroundColor Green
}

Write-Host ""
Write-Host "Готово! Все $($entries.Count) модов проверены (SHA-512) и сохранены в: $Target" -ForegroundColor Green
