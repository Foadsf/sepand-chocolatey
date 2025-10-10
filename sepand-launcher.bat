@echo off
setlocal

REM SEPAND - Farsi Font Downloader Launcher for DOSBox-X
REM Detects DOSBox-X installation and launches SEPAND with proper configuration

set "_DBX="

REM Check Chocolatey installation
if exist "C:\DOSBox-X\dosbox-x.exe" set "_DBX=C:\DOSBox-X\dosbox-x.exe"
if not "%_DBX%"=="" goto :found

REM Check Program Files
if exist "%ProgramFiles%\DOSBox-X\dosbox-x.exe" set "_DBX=%ProgramFiles%\DOSBox-X\dosbox-x.exe"
if not "%_DBX%"=="" goto :found

if exist "%ProgramFiles(x86)%\DOSBox-X\dosbox-x.exe" set "_DBX=%ProgramFiles(x86)%\DOSBox-X\dosbox-x.exe"
if not "%_DBX%"=="" goto :found

REM Check PATH
for %%F in (dosbox-x.exe) do (
    if not "%%~$PATH:F"=="" (
        set "_DBX=%%~$PATH:F"
        goto :found
    )
)

REM Check WinGet installation
for /d %%D in ("%LOCALAPPDATA%\Microsoft\WinGet\Packages\joncampbell123.DOSBox-X_*") do (
    if exist "%%D\dosbox-x.exe" (
        set "_DBX=%%D\dosbox-x.exe"
        goto :found
    )
)

REM Check Scoop installation
if exist "%USERPROFILE%\scoop\apps\dosbox-x\current\dosbox-x.exe" (
    set "_DBX=%USERPROFILE%\scoop\apps\dosbox-x\current\dosbox-x.exe"
    goto :found
)

REM Not found
echo ERROR: DOSBox-X not found. Please install it via:
echo   - Chocolatey: choco install dosbox-x
echo   - WinGet:     winget install joncampbell123.DOSBox-X
echo   - Scoop:      scoop install dosbox-x
exit /b 1

:found
REM Get the directory where Chocolatey installs this package
set "_SEPAND_ROOT=%~dp0SEPAND"

REM Launch DOSBox-X with compatibility settings for SEPAND
REM Minimal configuration to avoid "No byte handler" memory fault errors
REM No printer emulation to avoid DOSBox-X bug #3551
"%_DBX%" ^
  -set "output=opengl" ^
  -set "cpu core=normal" ^
  -set "cpu cputype=386_slow" ^
  -set "cpu cycles=3000" ^
  -set "dosbox machine=svga_et4000" ^
  -set "dosbox memsize=4" ^
  -set "xms=false" ^
  -set "ems=false" ^
  -c "mount c \"%CD%\"" ^
  -c "mount d \"%_SEPAND_ROOT%\"" ^
  -c "c:" ^
  -c "d:" ^
  -c "sepand /n/d25"

endlocal
