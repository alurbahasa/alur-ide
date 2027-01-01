# Periksa format, lalu bangun aplikasi; jalankan `siapkan.ps1` dulu.
param([string]$Kerja = (Join-Path $env:TEMP 'alur-ide'))
$ErrorActionPreference = 'Stop'
$Kerja = (Resolve-Path $Kerja).Path
$alur = Join-Path $Kerja 'alur\bangun\alur.exe'
$std = Join-Path $Kerja 'alur\pustaka'
Set-Location (Split-Path $PSScriptRoot)

# Sumber wajib sudah dalam gaya baku `alur format`; `vendor/` milik paket asalnya.
$salin = Join-Path $Kerja 'format.alur'
foreach ($f in Get-ChildItem sumber -Filter *.alur) {
    Copy-Item $f.FullName $salin -Force
    & $alur format $salin
    if ($LASTEXITCODE -ne 0 -or (Get-FileHash $salin).Hash -ne (Get-FileHash $f.FullName).Hash) { throw "format: $($f.Name)" }
}

New-Item -ItemType Directory -Force bangun | Out-Null
& $alur bangun sumber/utama.alur --subsistem jendela --pustaka-standar $std --beku -o bangun/alur-ide.exe
if ($LASTEXITCODE -ne 0) { throw "bangun gagal ($LASTEXITCODE)" }
