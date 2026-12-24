INTERFEROMETRY SIMULATOR V1.7 BETA 241226 - COMPLETE DOWNLOAD
=============================================================
Copyright (C) 2026 Andrew Thornett - GNU Affero General Public License,
version 3 (AGPL-3.0-only), the same licence as RadioScope.
See LICENSE.txt (full licence), LICENSING.txt (what is covered, credits)
and DISCLAIMER.txt.
Lichfield Radio Observatory - astronomy.me.uk
Feedback and problem reports: contact@astronomy.me.uk

PERMANENT BETA - DISCLAIMER
  This is amateur-produced beta software; no version is ever declared
  final. No warranty of any kind, no liability accepted for any loss or
  damage, and no guarantee of security: use it at your own risk. The
  full text is in DISCLAIMER.txt and on the "Licence and credits" tab.
  Please report problems to contact@astronomy.me.uk (or Feedback... at
  the top of the program's window).

A simulator for radio interferometry: plan two or more dishes in your
garden (0.7 m to 3 m or any size, 30 MHz to 20 GHz, many layout patterns),
see the fringes, spacings, signal-to-noise ratio, uv coverage and images you
can expect, explore fringes in 1-D and do aperture synthesis with CLEAN.

Inspired by (no code copied): J. Koeppen's Radio Interferometer Explorer
(Kiel), the Virtual Radio Interferometer (N. McKay, D. McKay, M. Wieringa),
Friendly VRI (C. Purcell) and APSYNSIM (I. Marti-Vidal) - see LICENSING.txt.

CONTENTS
  Manuals\                                 Word manuals for both versions
                                           (also inside the program: Manual tab, F1)
  Interferometry_Simulator_V1.7_GRC\       GNU Radio version
  Interferometry_Simulator_V1.7_Standalone\ Standalone version (no GNU Radio)

GNU RADIO VERSION
  Open "Interferometry_Simulator_V1.7_241226.grc" in GNU Radio Companion
  (GNU Radio 3.10 or later, e.g. radioconda) and press Run. All of its
  Python - including the manuals and licence texts - is inside the .grc file.

STANDALONE VERSION
  Windows: run Install_Interferometry_Simulator_Run-as-administrator.bat
  once, then start with Interferometry_Simulator-run-as-administrator.bat
  (or the desktop shortcut the installer makes). If RadioScope is installed
  and its Python already has everything needed, it is used as it is.
  Linux / macOS: sh Install_Interferometry_Simulator.sh once, then
  sh Interferometry_Simulator.sh

REVISION HISTORY
  V1.7  24 Dec 2026  The contact address is now contact@astronomy.me.uk
                     everywhere. No change to the simulation.
  V1.6   9 Dec 2026  Permanent BETA status and disclaimer in the program
                     (BETA notice at the top of the window, Disclaimer
                     page on the Licence and credits tab), in the manuals
                     (chapter 10.4) and in DISCLAIMER.txt; feedback
                     address contact@astronomy.me.uk with a Feedback...
                     button; files renamed to Name_Vx.y_DDMMYY. No change
                     to the simulation.
  V1.5  18 Nov 2026  Multi-dish summed output: new Fringes view showing the
                     real (cosine-correlator) output of every baseline and
                     their sum on the same plot, with the noise-free sum,
                     in-phase envelope and SNR of the sum; choose baselines
                     to sum by selecting rows in the baseline table; sum can
                     go to the live output and is added to the CSV data.
  V1.4  17 Nov 2026  GNU Radio version: the deprecated Throttle block is
                     removed; the Simulated correlator output block now
                     paces itself at samp_rate samples per second.
  V1.3  16 Nov 2026  Standalone installer, start, check and offline-bundle
                     files rebuilt on RadioScope's proven scripts; reuse of
                     RadioScope's Python; installation self-test; user
                     manuals for both versions in Word and inside the
                     program (Manual tab, F1); AGPL-3.0-only as RadioScope,
                     with the licence texts embedded (Licence and credits
                     tab); full credits to the programs that inspired it.
  V1.2  16 Nov 2026  Standalone version added; both versions in one ZIP.
  V1.1  16 Nov 2026  First release (GNU Radio version).
