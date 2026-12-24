#!/bin/sh
# SPDX-License-Identifier: AGPL-3.0-only
# Part of the Interferometry Simulator - Copyright (C) 2026 Andrew Thornett. GNU AGPL-3.0: see LICENSE.txt.
# ======================================================================
#  Interferometry Simulator V1.7 BETA 241226 - make the Linux / macOS offline bundle
#  (based on RadioScope's bundle maker, same author)
#  Run ONCE, with internet, on a computer of the same kind (Linux or macOS, same
#  processor) as the ones you will install on:   sh Make_Offline_Bundle.sh
# ======================================================================
cd "$(dirname "$0")" || exit 1
export PYTHONUTF8=1
export PYTHONNOUSERSITE=1
HERE="$(pwd)"
OS="$(uname -s)"; ARCH="$(uname -m)"
case "$OS" in
  Linux)  MFOS=Linux ;;
  Darwin) MFOS=MacOSX ;;
  *) echo " This is for Linux and macOS. On Windows use Make_Offline_Bundle_Run-as-administrator.bat."; exit 1 ;;
esac
case "$ARCH" in
  x86_64|amd64) MFARCH=x86_64 ;;
  arm64|aarch64) if [ "$MFOS" = MacOSX ]; then MFARCH=arm64; else MFARCH=aarch64; fi ;;
  *) echo " Unsupported processor: $ARCH"; exit 1 ;;
esac
B="$HERE/Interferometry_Simulator_offline/$MFOS-$MFARCH"
TM="${TMPDIR:-/tmp}/IFSim_bundle_mf"
URL="https://github.com/conda-forge/miniforge/releases/download/25.11.0-0/Miniforge3-$MFOS-$MFARCH.sh"
echo
echo " Interferometry Simulator offline bundle maker ($OS, $ARCH)"
echo " -----------------------------------------------------------"
echo " I will now download everything the Standalone installer needs, so that the simulator"
echo " can later be installed on a computer WITHOUT internet: Miniforge3 and the Python"
echo " packages, with their licences and a notice saying where their source code is."
echo " This needs internet and takes several minutes. The bundle goes into:"
echo "   $B"
echo
rm -rf "$B" "$TM"
mkdir -p "$B/pkgs"
fail() { echo; echo " $1"; rm -rf "$TM"; exit 1; }
echo "[1/5] Downloading Miniforge3 (about 90 MB)..."
MF="$B/Miniforge3-$MFOS-$MFARCH.sh"
if command -v curl >/dev/null 2>&1; then curl -fsSL -o "$MF" "$URL"; else wget -q -O "$MF" "$URL"; fi
[ -s "$MF" ] || fail "Could not download Miniforge3. Check the internet connection and try again."
echo "[2/5] Installing a temporary Miniforge3 into $TM (a few minutes) ..."
sh "$MF" -b -p "$TM" >/dev/null || fail "The temporary Miniforge3 did not install into $TM."
CONDA="$TM/bin/conda"
echo "[3/5] Installing the Python packages there, exactly as the installer does (several minutes)..."
"$CONDA" install -y -q -c conda-forge "python>=3.10,<3.14" numpy scipy pyqt matplotlib \
   || fail "The Python packages could not be downloaded. See the messages above."
echo "[4/5] Recording the exact package list and downloading every package into the bundle..."
"$CONDA" list --explicit --md5 > "$B/packages_explicit.txt"
CONDA_PKGS_DIRS="$B/pkgs" "$CONDA" create -y -q -p "$TM/envs/ifs_download" --download-only --file "$B/packages_explicit.txt"
echo "[5/5] Licences, the source-code notice and tidying up..."
"$TM/bin/python" "$HERE/simulator/offline_bundle.py" finish "$B" "$TM" "$B/pkgs" "$TM/pkgs"
RC=$?
cp -f "$HERE/LICENSE.txt" "$B/Interferometry_Simulator_LICENSE.txt"; cp -f "$HERE/LICENSING.txt" "$B/Interferometry_Simulator_LICENSING.txt"
rm -rf "$TM"
[ "$RC" = 0 ] || { echo " The bundle is not complete (see the WARNING above). Run this again."; exit 1; }
echo
echo " ==============================================================="
echo "  Offline bundle finished: $B"
echo "  Copy or zip the whole Standalone folder (with Interferometry_Simulator_offline)."
echo "  On the other computer run  sh Install_Interferometry_Simulator.sh  - no internet needed."
echo "  Give SOURCES_AND_LICENCES.txt with the bundle."
echo " ==============================================================="
