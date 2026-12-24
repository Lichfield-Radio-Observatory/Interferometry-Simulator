#!/bin/sh
# SPDX-License-Identifier: AGPL-3.0-only
# Part of the Interferometry Simulator - Copyright (C) 2026 Andrew Thornett. GNU AGPL-3.0: see LICENSE.txt.
# Start the Interferometry Simulator Standalone on Linux or macOS. Install first: sh Install_Interferometry_Simulator.sh
cd "$(dirname "$0")" || exit 1
export PYTHONUTF8=1
export PYTHONNOUSERSITE=1
RT=""
[ -f ifsim_runtime.txt ] && RT="$(head -n 1 ifsim_runtime.txt)"
[ -n "$RT" ] || RT="$HOME/.interferometry_simulator/miniforge3"
if [ -x "$RT/bin/python" ]; then PY="$RT/bin/python"
else
  echo "The Interferometry Simulator is not installed yet: run  sh Install_Interferometry_Simulator.sh  first (using ${PYTHON:-python3} for now)."
  PY="${PYTHON:-python3}"
fi
exec "$PY" Interferometry_Simulator.py "$@"
