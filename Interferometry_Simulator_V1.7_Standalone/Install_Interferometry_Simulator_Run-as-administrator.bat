@echo off
rem SPDX-License-Identifier: AGPL-3.0-only
rem Part of the Interferometry Simulator - Copyright (C) 2026 Andrew Thornett. GNU AGPL-3.0: see LICENSE.txt.
rem ======================================================================
rem  Interferometry Simulator V1.7 BETA 241226 - one-time installer (Windows 10/11, 64-bit)
rem  Installs a private Python (Miniforge3, conda-forge) with the packages the
rem  simulator needs. GNU Radio is NOT needed and is not installed. Nothing is
rem  added to your PATH. Based on RadioScope's installer (same author).
rem  If RadioScope's own Python already has every package needed, that Python is
rem  used as it is: nothing is downloaded and RadioScope is not changed.
rem ======================================================================
setlocal EnableExtensions
set "PYTHONUTF8=1"
rem only the simulator's own Python packages, not ones installed for your user account
set "PYTHONNOUSERSITE=1"
title Interferometry Simulator installer
cd /d "%~dp0"

set "RT=%LOCALAPPDATA%\InterferometrySimulator\miniforge3"
echo "%RT%" | find " " >nul && set "RT=%SystemDrive%\InterferometrySimulator_runtime\miniforge3"

rem offline bundle (made by Make_Offline_Bundle_Run-as-administrator.bat) next to this file
set "OFF=%~dp0Interferometry_Simulator_offline\windows"
set "OFFLINE="
if exist "%OFF%\Miniforge3-Windows-x86_64.exe" if exist "%OFF%\packages_explicit.txt" if exist "%OFF%\pkgs" set "OFFLINE=1"

echo.
echo  Interferometry Simulator Standalone installer
echo  ----------------------------------------------
echo  I will now install the software for the Standalone version of the
echo  Interferometry Simulator: a private copy of Python (Miniforge3, from
echo  conda-forge) and the Python packages it uses (NumPy, SciPy, Matplotlib
echo  and PyQt). GNU Radio is not needed.
echo.
echo  If RadioScope is installed on this computer and its Python already has
echo  these packages, that Python is used: nothing is downloaded and RadioScope
echo  is not changed.
echo.
echo  Otherwise the first installation on a computer takes several minutes
echo  (usually 5-10) and needs an internet connection (not with an offline
echo  bundle) and about 1 GB of disk space. You only need to do it once.
echo  Please leave this window open until it says "Installation finished".
echo.
if defined OFFLINE (
  echo  Offline bundle found in Interferometry_Simulator_offline\windows: everything
  echo  is installed from it and no internet connection is needed.
  echo.
)

if exist "%RT%\python.exe" goto havepy
if defined OFFLINE goto newpy

rem Reuse RadioScope's Python if it already has every package the simulator needs
set "REUSE="
for %%R in ("%LOCALAPPDATA%\RadioScope\miniforge3" "%SystemDrive%\RadioScope_runtime\miniforge3") do (
  if exist "%%~R\python.exe" if not defined REUSE call :tryreuse "%%~R"
)
if not defined REUSE goto newpy
set "RT=%REUSE%"
echo  RadioScope's Python was found in
echo    %RT%
echo  and it already has every package the simulator needs, so it is used as it
echo  is. Nothing is downloaded and RadioScope is not changed.
echo.
echo [1/4] No download needed.
echo [2/4] No Miniforge3 installation needed.
echo [3/4] No packages needed.
goto pkgsdone

:newpy
echo  Python runtime folder: %RT%
echo.
rem a fixed Miniforge release (25.11.0, Python 3.12), as RadioScope uses
set "MF=%TEMP%\Miniforge3-Windows-x86_64.exe"
if not defined OFFLINE goto mfdownload
set "MF=%OFF%\Miniforge3-Windows-x86_64.exe"
echo [1/4] Using Miniforge3 from the offline bundle.
goto mfready
:mfdownload
echo [1/4] Downloading Miniforge3 (about 90 MB) - this can take a minute or two...
powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; $ProgressPreference='SilentlyContinue'; Invoke-WebRequest -UseBasicParsing -Uri 'https://github.com/conda-forge/miniforge/releases/download/25.11.0-0/Miniforge3-Windows-x86_64.exe' -OutFile '%MF%'"
if not exist "%MF%" curl.exe -L -o "%MF%" "https://github.com/conda-forge/miniforge/releases/download/25.11.0-0/Miniforge3-Windows-x86_64.exe"
if not exist "%MF%" goto dlfail

:mfready
echo [2/4] Installing Miniforge3 into %RT% (a few minutes; the window may look idle) ...
start /wait "" "%MF%" /InstallationType=JustMe /RegisterPython=0 /AddToPath=0 /S /D=%RT%
if not exist "%RT%\python.exe" goto instfail
if not defined OFFLINE del "%MF%" >nul 2>&1

:havepy
call "%RT%\Scripts\activate.bat" "%RT%"
if errorlevel 1 goto instfail
if defined OFFLINE goto offinst
echo [3/4] Installing Python packages (NumPy, SciPy, Matplotlib, PyQt).
echo       This is the longest step - several minutes, with long pauses between messages.
rem Python kept below 3.14 (tested with 3.11 to 3.13); an existing 3.10-3.13 is left as it is
call conda install -y -c conda-forge "python>=3.10,<3.14" numpy scipy pyqt matplotlib
if errorlevel 1 goto pkgfail
goto pkgsdone

:offinst
echo [3/4] Installing the Python packages from the offline bundle.
echo       This is the longest step - several minutes, with long pauses between messages.
if not exist "%RT%\pkgs" mkdir "%RT%\pkgs"
xcopy /y /q "%OFF%\pkgs\*" "%RT%\pkgs\" >nul
call conda install -y --offline --file "%OFF%\packages_explicit.txt"
if errorlevel 1 goto offfail

:pkgsdone
> "%~dp0ifsim_runtime.txt" echo %RT%
call "%RT%\Scripts\activate.bat" "%RT%" >nul 2>&1
echo [4/4] Checking the installation...
"%RT%\python.exe" "%~dp0Interferometry_Simulator.py" --selftest
if errorlevel 1 goto testfail
rem desktop shortcut to the start file
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Desktop')+'\Interferometry Simulator.lnk'); $s.TargetPath='%~dp0Interferometry_Simulator-run-as-administrator.bat'; $s.WorkingDirectory='%~dp0'; $s.Description='Interferometry Simulator V1.7 BETA 241226'; $s.Save()" >nul 2>&1
echo.
echo  ===============================================================
echo   Installation finished. Start the Interferometry Simulator with
echo   Interferometry_Simulator-run-as-administrator.bat
echo   or the "Interferometry Simulator" shortcut on your desktop.
echo  ===============================================================
if /i not "%~1"=="nopause" pause
exit /b 0

:tryreuse
"%~1\python.exe" -c "import numpy, matplotlib, PyQt5.QtWidgets" >nul 2>&1 && set "REUSE=%~1"
exit /b 0

:dlfail
echo.
echo  Could not download Miniforge3. Check the internet connection, or download
echo  Miniforge3-Windows-x86_64.exe yourself from
echo  https://github.com/conda-forge/miniforge/releases and save it as
echo  %MF%
echo  then run this installer again.
goto failend

:instfail
echo.
echo  Miniforge3 did not install into %RT%.
echo  Delete that folder if it exists, then run
echo  Install_Interferometry_Simulator_Run-as-administrator.bat again.
goto failend

:testfail
echo.
echo  ===============================================================
echo   The installation check found a problem (see the lines marked
echo   MISSING or FAILED above). The simulator may not start. Run
echo   Install_Interferometry_Simulator_Run-as-administrator.bat again; if
echo   the problem stays, see "Troubleshooting" in the manual.
echo  ===============================================================
goto failend

:offfail
echo.
echo  The packages could not be installed from the offline bundle (see above).
echo  Make the bundle again with Make_Offline_Bundle_Run-as-administrator.bat,
echo  or remove the Interferometry_Simulator_offline folder to install from the internet.
goto failend

:pkgfail
echo.
echo  The Python packages could not be installed. See the messages above.
goto failend

:failend
if /i not "%~1"=="nopause" pause
exit /b 1
