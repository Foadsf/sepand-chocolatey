$ErrorActionPreference = 'SilentlyContinue'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

Write-Host "Uninstalling SEPAND..."

# Remove the shim
Uninstall-BinFile -Name 'sepand'

# Clean up files
Remove-Item -Recurse -Force (Join-Path $toolsDir 'SEPAND') -ErrorAction SilentlyContinue
Remove-Item -Force (Join-Path $toolsDir 'SEPAND.zip') -ErrorAction SilentlyContinue
Remove-Item -Force (Join-Path $toolsDir 'sepand.bat') -ErrorAction SilentlyContinue

Write-Host "SEPAND uninstalled successfully."
