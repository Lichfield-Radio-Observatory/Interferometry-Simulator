@echo off
rem SPDX-License-Identifier: AGPL-3.0-only
rem Part of the Interferometry Simulator - Copyright (C) 2026 Andrew Thornett. GNU AGPL-3.0: see LICENSE.txt.
rem Start the Interferometry Simulator with a console window showing all messages (for troubleshooting).
setlocal
set "PYTHONUTF8=1"
rem only the simulator's own Python packages, not ones installed for your user account
set "PYTHONNOUSERSITE=1"
cd /d "%~dp0"
set "RT="
if exist "%~dp0ifsim_runtime.txt" set /p RT=<"%~dp0ifsim_runtime.txt"
if not defined RT set "RT=%LOCALAPPDATA%\InterferometrySimulator\miniforge3"
if not exist "%RT%\python.exe" if exist "%SystemDrive%\InterferometrySimulator_runtime\miniforge3\python.exe" set "RT=%SystemDrive%\InterferometrySimulator_runtime\miniforge3"
if not exist "%RT%\python.exe" (
  echo The Interferometry Simulator is not installed yet.
  echo Run Install_Interferometry_Simulator_Run-as-administrator.bat first.
  pause
  exit /b 1
)
call "%RT%\Scripts\activate.bat" "%RT%"
"%RT%\python.exe" "%~dp0Interferometry_Simulator.py" %*
echo.
echo The Interferometry Simulator has closed.
pause
