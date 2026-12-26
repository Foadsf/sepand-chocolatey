$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$packageDir = Split-Path -Parent $toolsDir

Write-Host "Starting SEPAND installation..."

# Check for existing DOSBox-X installation from various sources
$dosboxPath = $null

# Check common installation paths
$possiblePaths = @(
    "C:\DOSBox-X\dosbox-x.exe",
    "$env:ProgramFiles\DOSBox-X\dosbox-x.exe",
    "${env:ProgramFiles(x86)}\DOSBox-X\dosbox-x.exe",
    "$env:LOCALAPPDATA\Microsoft\WinGet\Packages\joncampbell123.DOSBox-X_*\dosbox-x.exe",
    "$env:USERPROFILE\scoop\apps\dosbox-x\current\dosbox-x.exe"
)

foreach ($path in $possiblePaths) {
    $resolved = Resolve-Path $path -ErrorAction SilentlyContinue
    if ($resolved) {
        $dosboxPath = $resolved.Path
        Write-Host "Found existing DOSBox-X at: $dosboxPath"
        break
    }
}

# Check PATH
if (-not $dosboxPath) {
    $pathCmd = Get-Command dosbox-x.exe -ErrorAction SilentlyContinue
    if ($pathCmd) {
        $dosboxPath = $pathCmd.Source
        Write-Host "Found DOSBox-X in PATH: $dosboxPath"
    }
}

# If no existing installation found, DOSBox-X will be installed via dependency
if (-not $dosboxPath) {
    Write-Host "No existing DOSBox-X installation found. It will be installed as a dependency."
}

# Download SEPAND from GitHub release
$params = @{
    PackageName  = 'sepand'
    Url          = 'https://github.com/Foadsf/sepand-chocolatey/releases/download/v2.1.0/SEPAND.zip'
    FileFullPath = (Join-Path $toolsDir 'SEPAND.zip')
    Checksum     = '7602F57EA47E992C196F88A0FB6436B493F52478BAB85B2EF388E601DE06B8BA'
    ChecksumType = 'sha256'
}

Get-ChocolateyWebFile @params

# Extract to SEPAND directory
$extractPath = Join-Path $toolsDir 'SEPAND'
$zipPath = Join-Path $toolsDir 'SEPAND.zip'
Get-ChocolateyUnzip -FileFullPath $zipPath -Destination $extractPath
Remove-Item -LiteralPath $zipPath -Force -ErrorAction SilentlyContinue

# Create .ignore files to prevent Chocolatey from shimming executables
$ignoreFiles = @(
    (Join-Path $extractPath 'SEPAND.EXE.ignore')
)

foreach ($ignoreFile in $ignoreFiles) {
    New-Item -ItemType File -Path $ignoreFile -Force | Out-Null
}

Write-Host "Created .ignore files to prevent automatic shimming of executables"

# Copy the launcher batch file from package directory to tools
$sourceLauncher = Join-Path $packageDir 'sepand-launcher.bat'
$targetLauncher = Join-Path $toolsDir 'sepand.bat'

if (Test-Path $sourceLauncher) {
    Copy-Item -Path $sourceLauncher -Destination $targetLauncher -Force
    Write-Host "Copied launcher batch file to tools directory"

    Write-Host "Creating shim for sepand.bat..."
    Install-BinFile -Name 'sepand' -Path $targetLauncher

    Write-Host ""
    Write-Host "SEPAND installation complete!"
    Write-Host "Run 'sepand' from any directory to start the program."
    Write-Host "Press both SHIFT keys simultaneously inside DOSBox-X to access configuration menu."
}
else {
    throw "Launcher batch file not found at: $sourceLauncher"
}
