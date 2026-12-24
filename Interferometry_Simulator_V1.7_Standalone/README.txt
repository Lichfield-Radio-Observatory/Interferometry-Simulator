INTERFEROMETRY SIMULATOR V1.7 BETA 241226 - STANDALONE VERSION
==============================================================
Copyright (C) 2026 Andrew Thornett - GNU AGPL-3.0 (AGPL-3.0-only).
See LICENSE.txt, LICENSING.txt and DISCLAIMER.txt.

PERMANENT BETA - DISCLAIMER
  This is amateur-produced beta software; no version is ever declared
  final. No warranty of any kind, no liability accepted for any loss or
  damage, and no guarantee of security: use it at your own risk. The
  full text is in DISCLAIMER.txt and on the "Licence and credits" tab.
  Please report problems to contact@astronomy.me.uk (or Feedback... at
  the top of the program's window).

The same program as the GNU Radio version, without GNU Radio. The live
GNU Radio stream is replaced by on-screen "Live correlator playback".
Full instructions: Interferometry_Simulator_Standalone_V1.7_241226_Manual.docx
(also inside the program on the Manual tab - press F1).

WINDOWS
  1. Unzip the whole folder somewhere you can write to (e.g. Documents).
  2. Run Install_Interferometry_Simulator_Run-as-administrator.bat (once).
     - If RadioScope is installed and its Python already has NumPy,
       Matplotlib and PyQt5, that Python is used as it is: nothing is
       downloaded and RadioScope is not changed.
     - Otherwise it installs a private Python (Miniforge3 25.11.0, from
       conda-forge) with NumPy, SciPy, Matplotlib and PyQt into
       %LOCALAPPDATA%\InterferometrySimulator\miniforge3 (or, if that path
       contains spaces, C:\InterferometrySimulator_runtime\miniforge3 -
       the same arrangement as RadioScope). Needs internet and about 1 GB;
       takes several minutes.
     It ends with an installation check and makes a desktop shortcut.
     If Windows SmartScreen appears, choose More info > Run anyway.
  3. Start the program with Interferometry_Simulator-run-as-administrator.bat
     or the "Interferometry Simulator" desktop shortcut.

  Interferometry_Simulator_with_console.bat   start with a console (troubleshooting)
  Check_Interferometry_Simulator.bat          run the installation check again
  Make_Offline_Bundle_Run-as-administrator.bat
      On a PC with internet: puts Miniforge3 and every package (with their
      licences and SOURCES_AND_LICENCES.txt) into
      Interferometry_Simulator_offline\windows. Copy the whole folder to a
      PC without internet and run the installer there.

LINUX / macOS
  sh Install_Interferometry_Simulator.sh     (once)
  sh Interferometry_Simulator.sh             (to start)
  sh Check_Interferometry_Simulator.sh       (to check)
  sh Make_Offline_Bundle.sh                  (offline bundle)

YOUR OWN PYTHON (3.10 - 3.13)
  python -m pip install -r requirements.txt
  python Interferometry_Simulator.py
  python Interferometry_Simulator.py --selftest

FILES
  Interferometry_Simulator.py   start-up file
  simulator\ifsim.py            the simulator (same code as in the .grc),
                                with the manuals, licence texts and disclaimer
  simulator\offline_bundle.py   helper for the offline-bundle makers
  *.bat / *.sh                  install, start, check and bundle files

To remove: delete this folder, the desktop shortcut and the runtime folder
named in ifsim_runtime.txt - unless that is RadioScope's Python.
