#!/bin/sh
# SPDX-License-Identifier: AGPL-3.0-only
# Part of the Interferometry Simulator - Copyright (C) 2026 Andrew Thornett. GNU AGPL-3.0: see LICENSE.txt.
# ======================================================================
#  Interferometry Simulator V1.7 BETA 241226 - one-time installer for Linux and macOS
#  (based on RadioScope's installer, same author). Installs a private Python
#  (Miniforge3, conda-forge) with the packages the simulator needs. GNU Radio is
#  NOT needed. Nothing is added to your PATH or shell start-up files. If
#  RadioScope's Python already has every package needed, it is used as it is.
#  Run it from a terminal in this folder:   sh Install_Interferometry_Simulator.sh
# ======================================================================
cd "$(dirname "$0")" || exit 1
export PYTHONUTF8=1
export PYTHONNOUSERSITE=1
HERE="$(pwd)"
RT="${IFSIM_RUNTIME:-$HOME/.interferometry_simulator/miniforge3}"
OS="$(uname -s)"
ARCH="$(uname -m)"
case "$OS" in
  Linux)  MFOS=Linux ;;
  Darwin) MFOS=MacOSX ;;
  *) echo " This installer is for Linux and macOS. On Windows use Install_Interferometry_Simulator_Run-as-administrator.bat."; exit 1 ;;
esac
case "$ARCH" in
  x86_64|amd64) MFARCH=x86_64 ;;
  arm64|aarch64) if [ "$MFOS" = MacOSX ]; then MFARCH=arm64; else MFARCH=aarch64; fi ;;
  *) echo " Unsupported processor: $ARCH"; exit 1 ;;
esac
OFF="$HERE/Interferometry_Simulator_offline/$MFOS-$MFARCH"
OFFLINE=
if [ -s "$OFF/Miniforge3-$MFOS-$MFARCH.sh" ] && [ -s "$OFF/packages_explicit.txt" ] && [ -d "$OFF/pkgs" ]; then OFFLINE=1; fi

echo
echo " Interferometry Simulator Standalone installer ($OS, $ARCH)"
echo " -----------------------------------------------------------"
echo " I will now install the software for the Standalone version of the Interferometry"
echo " Simulator: a private copy of Python (Miniforge3, from conda-forge) and the Python"
echo " packages it uses (NumPy, SciPy, Matplotlib, PyQt). GNU Radio is not needed."
echo " If RadioScope's Python already has these packages it is used, unchanged."
echo " Otherwise this takes several minutes (usually 5-10), needs internet (not with an"
echo " offline bundle) and about 1 GB of disk space. You only need to do it once."
echo
[ -n "$OFFLINE" ] && echo " Offline bundle found in Interferometry_Simulator_offline/$MFOS-$MFARCH: no internet needed."

if [ ! -x "$RT/bin/python" ] && [ -z "$OFFLINE" ]; then
  RS="$HOME/.radioscope/miniforge3"
  if [ -x "$RS/bin/python" ] && "$RS/bin/python" -c "import numpy, matplotlib, PyQt5.QtWidgets" >/dev/null 2>&1; then
    RT="$RS"
    echo " RadioScope's Python ($RT) already has every package needed: it is used as it is."
    echo "[1/4] No download needed.  [2/4] No Miniforge3 installation needed.  [3/4] No packages needed."
    REUSED=1
  fi
fi
echo " Python runtime folder: $RT"
echo

if [ -z "$REUSED" ]; then
if [ ! -x "$RT/bin/python" ]; then
  MF="${TMPDIR:-/tmp}/Miniforge3-$MFOS-$MFARCH.sh"
  MFVER=25.11.0-0      # a fixed Miniforge release (Python 3.12), as RadioScope uses
  URL="https://github.com/conda-forge/miniforge/releases/download/$MFVER/Miniforge3-$MFOS-$MFARCH.sh"
  if [ -n "$OFFLINE" ]; then
    MF="$OFF/Miniforge3-$MFOS-$MFARCH.sh"
    echo "[1/4] Using Miniforge3 from the offline bundle."
  else
    echo "[1/4] Downloading Miniforge3 (about 90 MB) - this can take a minute or two..."
    if command -v curl >/dev/null 2>&1; then curl -fsSL -o "$MF" "$URL"; else wget -q -O "$MF" "$URL"; fi
  fi
  if [ ! -s "$MF" ]; then
    echo " Could not download Miniforge. Check the internet connection, or download"
    echo " Miniforge3-$MFOS-$MFARCH.sh from https://github.com/conda-forge/miniforge/releases/tag/$MFVER,"
    echo " save it as $MF and run this installer again."
    exit 1
  fi
  echo "[2/4] Installing Miniforge3 into $RT (a few minutes) ..."
  mkdir -p "$(dirname "$RT")"
  sh "$MF" -b -p "$RT" >/dev/null || { echo " Miniforge did not install into $RT. Delete that folder and try again."; exit 1; }
  [ -z "$OFFLINE" ] && rm -f "$MF"
fi
CONDA="$RT/bin/conda"
if [ -n "$OFFLINE" ]; then
  echo "[3/4] Installing the Python packages from the offline bundle (several minutes)..."
  mkdir -p "$RT/pkgs"
  cp -f "$OFF"/pkgs/* "$RT/pkgs/"
  "$CONDA" install -y -q --offline --file "$OFF/packages_explicit.txt" || {
    echo " The packages could not be installed from the offline bundle (see above)."
    echo " Make the bundle again with Make_Offline_Bundle.sh, or remove the"
    echo " Interferometry_Simulator_offline folder to install from the internet."; exit 1; }
else
  echo "[3/4] Installing Python packages (NumPy, SciPy, Matplotlib, PyQt) - several minutes..."
  "$CONDA" install -y -q -c conda-forge "python>=3.10,<3.14" numpy scipy pyqt matplotlib \
    || { echo " The Python packages could not be installed. See the messages above."; exit 1; }
fi
fi

echo "$RT" > "$HERE/ifsim_runtime.txt"
chmod +x "$HERE/Interferometry_Simulator.sh" "$HERE/Check_Interferometry_Simulator.sh" 2>/dev/null
echo "[4/4] Checking the installation..."
if "$RT/bin/python" "$HERE/Interferometry_Simulator.py" --selftest; then
  echo
  echo " ==============================================================="
  echo "  Installation finished. Start the simulator with:"
  echo "      sh Interferometry_Simulator.sh"
  echo " ==============================================================="
else
  echo
  echo " ==============================================================="
  echo "  The installation check found a problem (see the lines marked"
  echo "  MISSING or FAILED above). Run this installer again; if the"
  echo "  problem stays, see \"Troubleshooting\" in the manual."
  echo " ==============================================================="
  exit 1
fi
