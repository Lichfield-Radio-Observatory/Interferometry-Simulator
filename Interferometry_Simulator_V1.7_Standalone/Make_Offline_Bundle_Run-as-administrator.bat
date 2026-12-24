@echo off
rem SPDX-License-Identifier: AGPL-3.0-only
rem Part of the Interferometry Simulator - Copyright (C) 2026 Andrew Thornett. GNU AGPL-3.0: see LICENSE.txt.
rem ======================================================================
rem  Interferometry Simulator V1.7 BETA 241226 - make the Windows offline bundle
rem  (based on RadioScope's bundle maker, same author)
rem  Run ONCE on a Windows PC WITH internet. It downloads everything that
rem  Install_Interferometry_Simulator_Run-as-administrator.bat would download
rem  (Miniforge3 and the conda-forge packages) into the folder
rem  Interferometry_Simulator_offline\windows next to this file, with the
rem  licences and the source-code notice. Then zip the whole Standalone folder:
rem  the installer finds the bundle and needs no internet.
rem  It does not change an existing installation.
rem ======================================================================
setlocal EnableExtensions
set "PYTHONUTF8=1"
set "PYTHONNOUSERSITE=1"
title Interferometry Simulator offline bundle maker
cd /d "%~dp0"

set "B=%~dp0Interferometry_Simulator_offline\windows"
set "TM=%TEMP%\IFSim_bundle_mf"
echo "%TM%" | find " " >nul && set "TM=%SystemDrive%\IFSim_bundle_tmp"
set "MFURL=https://github.com/conda-forge/miniforge/releases/download/25.11.0-0/Miniforge3-Windows-x86_64.exe"

echo.
echo  Interferometry Simulator offline bundle maker (Windows)
echo  -------------------------------------------------------
echo  I will now download everything the Standalone installer needs, so that
echo  the simulator can later be installed on a computer WITHOUT internet:
echo  Miniforge3 and the Python packages, with their licences and a notice
echo  saying where their source code is.
echo.
echo  This needs an internet connection and takes several minutes (often 5-15).
echo  The bundle is about 0.3-0.6 GB and goes into:
echo    %B%
echo  A temporary copy of Miniforge3 is installed in %TM% and removed at the end.
echo  Your existing installation is not changed.
echo.

if not exist "%B%" goto nooldbundle
echo  An older bundle is in %B% - it is removed first.
rmdir /s /q "%B%"
:nooldbundle
if exist "%TM%" rmdir /s /q "%TM%"
mkdir "%B%\pkgs" >nul 2>&1

echo [1/5] Downloading Miniforge3 (about 90 MB)...
set "MF=%B%\Miniforge3-Windows-x86_64.exe"
powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; $ProgressPreference='SilentlyContinue'; Invoke-WebRequest -UseBasicParsing -Uri '%MFURL%' -OutFile '%MF%'"
if not exist "%MF%" curl.exe -L -o "%MF%" "%MFURL%"
if not exist "%MF%" goto fail_dl

echo [2/5] Installing a temporary Miniforge3 into %TM% (a few minutes) ...
start /wait "" "%MF%" /InstallationType=JustMe /RegisterPython=0 /AddToPath=0 /S /D=%TM%
if not exist "%TM%\python.exe" goto fail_mf
call "%TM%\Scripts\activate.bat" "%TM%"
if errorlevel 1 goto fail_mf

echo [3/5] Installing the Python packages there, exactly as the installer does
echo       (the longest step - several minutes, with long pauses).
call conda install -y -c conda-forge "python>=3.10,<3.14" numpy scipy pyqt matplotlib
if errorlevel 1 goto fail_pkg

echo [4/5] Recording the exact package list and downloading every package into the bundle...
call conda list --explicit --md5 > "%B%\packages_explicit.txt"
set "CONDA_PKGS_DIRS=%B%\pkgs"
call conda create -y -p "%TM%\envs\ifs_download" --download-only --file "%B%\packages_explicit.txt"
set "CONDA_PKGS_DIRS="

echo [5/5] Licences, the source-code notice and tidying up...
python "%~dp0simulator\offline_bundle.py" finish "%B%" "%TM%" "%B%\pkgs" "%TM%\pkgs"
set "RC=%errorlevel%"
copy /y "%~dp0LICENSE.txt" "%B%\Interferometry_Simulator_LICENSE.txt" >nul
copy /y "%~dp0LICENSING.txt" "%B%\Interferometry_Simulator_LICENSING.txt" >nul
call conda deactivate >nul 2>&1
rmdir /s /q "%TM%" >nul 2>&1
if not "%RC%"=="0" goto fail_finish

echo.
echo  ===============================================================
echo   Offline bundle finished:
echo     %B%
echo   Now zip the whole Interferometry_Simulator_V1.7_Standalone folder
echo   (it includes the Interferometry_Simulator_offline folder). On the
echo   other computer, unzip it and run
echo   Install_Interferometry_Simulator_Run-as-administrator.bat - it installs
echo   from the bundle, with no internet. Give SOURCES_AND_LICENCES.txt with
echo   the bundle.
echo  ===============================================================
pause
exit /b 0

:fail_dl
echo.
echo  Could not download Miniforge3. Check the internet connection and try again.
goto failend
:fail_mf
echo.
echo  The temporary Miniforge3 did not install into %TM%.
echo  Run this file again.
goto failend
:fail_pkg
echo.
echo  The Python packages could not be downloaded. See the messages above.
goto failend
:fail_finish
echo.
echo  The bundle is not complete (see the WARNING above). Run this again.
goto failend
:failend
call conda deactivate >nul 2>&1
if exist "%TM%" rmdir /s /q "%TM%" >nul 2>&1
pause
exit /b 1
