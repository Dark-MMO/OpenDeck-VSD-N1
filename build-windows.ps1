# Builds the plugin on Windows and packages it as a zip for OpenDeck.
#   powershell -ExecutionPolicy Bypass -File .\build-windows.ps1            (build + zip)
#   powershell -ExecutionPolicy Bypass -File .\build-windows.ps1 -Install   (also install)
param([switch]$Install)
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

$id = 'com.github.rattenjunge-samu.opendeck-n1.sdPlugin'

if (-not (Get-Command cargo -ErrorAction SilentlyContinue)) {
    throw 'cargo not found. Install Rust from https://rustup.rs, then open a new terminal.'
}
cargo build --release --locked
if ($LASTEXITCODE -ne 0) { throw 'Build failed. Read the first "error" line above.' }

$stage = Join-Path $PSScriptRoot "build\$id"
if (Test-Path build) { Remove-Item build -Recurse -Force }
New-Item -ItemType Directory -Force $stage | Out-Null
Copy-Item manifest.json, LICENSE $stage
Copy-Item assets $stage -Recurse
Copy-Item target\release\opendeck-n1.exe (Join-Path $stage 'opendeck-n1-win.exe')

# Windows' own tar writes a standard zip. Git's tar, if first on PATH, cannot.
& "$env:SystemRoot\System32\tar.exe" -a -c -f build\opendeck-n1-windows.plugin.zip -C build $id
if ($LASTEXITCODE -ne 0) { throw 'Creating the zip failed.' }
Write-Host 'Package: build\opendeck-n1-windows.plugin.zip'

if ($Install) {
    if (Get-Process opendeck -ErrorAction SilentlyContinue) {
        throw 'OpenDeck is running. Quit it from the tray icon, then run this again.'
    }
    $plugins = Join-Path $env:APPDATA 'opendeck\plugins'
    $dest = Join-Path $plugins $id
    New-Item -ItemType Directory -Force $plugins | Out-Null
    if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }
    Copy-Item $stage $plugins -Recurse
    Write-Host "Installed to $dest"
}
