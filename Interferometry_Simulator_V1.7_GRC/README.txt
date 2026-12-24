INTERFEROMETRY SIMULATOR V1.7 BETA 241226 - GNU RADIO VERSION
=============================================================
Copyright (C) 2026 Andrew Thornett - GNU AGPL-3.0 (AGPL-3.0-only).
See LICENSE.txt, LICENSING.txt and DISCLAIMER.txt.

PERMANENT BETA - DISCLAIMER
  This is amateur-produced beta software; no version is ever declared
  final. No warranty of any kind, no liability accepted for any loss or
  damage, and no guarantee of security: use it at your own risk. The
  full text is in DISCLAIMER.txt and on the "Licence and credits" tab.
  Please report problems to contact@astronomy.me.uk (or Feedback... at
  the top of the program's window).

Needs: GNU Radio 3.10 or later with GNU Radio Companion (radioconda is the
easiest way on Windows), which includes NumPy, Matplotlib and PyQt5.
SciPy is used if present but is not essential. No receiver is needed.

To run:
  1. Open "Interferometry_Simulator_V1.7_241226.grc" in GNU Radio Companion.
  2. Press Run (F6). GNU Radio Companion writes the Python files it needs
     next to the .grc file and starts the program.

Manual: Interferometry_Simulator_V1.7_241226_Manual.docx (Word), and inside
the program on the Manual tab (press F1), which can also open or save the
Word manuals. The licence, credits and disclaimer are on the "Licence and
credits" tab.

Everything is inside the .grc file - there are no separate Python files:
  - Python Module "ifsim": the simulator, its manuals, licence texts
    and disclaimer.
  - Python Block "Simulated correlator output": streams the selected
    baseline's simulated correlator output into the flowgraph.
  - Python Snippet: places the simulator in the GNU Radio window.
  - QT GUI Time Sinks and a playback-speed control, shown on the
    simulator's "Live GNU Radio output" tab.
