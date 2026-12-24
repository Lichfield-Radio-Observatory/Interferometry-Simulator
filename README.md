# Interferometry Simulator

**Version V1.7 BETA - 24 December 2026 (241226)**  
A simulator for radio interferometry and a back-yard dish planner for amateur radio astronomy: place two or more dishes in your garden, and see the fringes, spacings, signal-to-noise ratio, uv coverage and images you can expect - before you build anything. No receiver is needed.

Author: **Andrew Thornett**, Lichfield Radio Observatory - [astronomy.me.uk](https://astronomy.me.uk)  
Feedback and problem reports: **contact@astronomy.me.uk** (or **Feedback...** at the top right of the program's window)

> **Permanent BETA - disclaimer.** This is amateur-produced software, given free in the hope that it is useful, and it will always stay BETA: every release is tested before it is published, but no version is ever declared final. There is **no warranty of any kind** and **no liability is accepted** for any damage or loss from its use - to your equipment, computer, data or anything else - and its **security cannot be guaranteed**. Use it at your own risk, keep backups of your data, and please report problems to contact@astronomy.me.uk. The full text is in [DISCLAIMER.txt](DISCLAIMER.txt).

**Licence:** free software under the **GNU Affero General Public License version 3** (AGPL-3.0-only) - see [LICENSE](LICENSE). What is covered, the credits and the third-party software it uses: [LICENSING.txt](LICENSING.txt).

![The Back-yard Planner tab](docs/images/Back-yard_Planner.png)

## Download

Press the green **Code** button on this page and choose **Download ZIP**, unzip it somewhere you can write to - for example `D:\` or your Documents folder - and open the folder of the version you want. The repository holds the files of the release download Interferometry_Simulator_V1.7_241226.zip; `SHA256SUMS.txt` lets you check every file.

| Folder | Version |
|---|---|
| `Interferometry_Simulator_V1.7_GRC` | **GNU Radio version**: open `Interferometry_Simulator_V1.7_241226.grc` in GNU Radio Companion (GNU Radio 3.10 or later; on Windows and macOS install [radioconda](https://github.com/ryanvolz/radioconda)) and press Run (F6). All of its Python, the manuals, the licence texts and the disclaimer are inside the one .grc file. |
| `Interferometry_Simulator_V1.7_Standalone` | **Standalone version** - no GNU Radio needed. Windows: run `Install_Interferometry_Simulator_Run-as-administrator.bat` once (right-click > Run as administrator), then start with `Interferometry_Simulator-run-as-administrator.bat` or the desktop shortcut the installer makes. Linux / macOS: `sh Install_Interferometry_Simulator.sh` once, then `sh Interferometry_Simulator.sh`. With your own Python (3.10 - 3.13): `python -m pip install -r requirements.txt`, then `python Interferometry_Simulator.py`. An offline bundle can be made for a computer without internet. |
| `Manuals` | The manuals of both versions as Word files. They also open inside the program (**Manual** tab, **F1**). |

Each folder has its own `README.txt` with the full instructions.

## What it does

| Part | What it is for |
|---|---|
| Back-yard Planner | Two or more dishes of 0.7, 1.0, 1.2, 1.5, 2 or 3 m (or any size, mixed sizes allowed), 30 MHz to 20 GHz including 1420 MHz, in many layout patterns: the baselines, fringe spacings and signal-to-noise ratio to expect from the Sun, Cas A, Cyg A, Tau A and Vir A. |
| Fringe Explorer | Fringes in one dimension: instrument configurations, antenna patterns, sky sources and display settings. |
| Fringes (multi-dish sum) | The real (cosine-correlator) output of every baseline and their sum on one plot, with the noise-free sum, the in-phase envelope and the SNR of the sum; choose the baselines to sum in the baseline table. |
| Aperture Synthesis | Array, uv coverage, Fourier plane and image panels; several array configurations accumulated; image files as sky models; visibility weighting, antenna gain errors and CLEAN with residuals. |
| Live output | GNU Radio version: the simulated correlator output of the selected baseline (or the sum) streamed into the flowgraph and shown on QT GUI Time Sinks. Standalone version: live correlator playback on screen. Data can be saved as CSV. |
| Manual, Licence and credits | The manual (F1), the licence texts, the credits and the disclaimer, inside the program. |

![The Aperture Synthesis tab](docs/images/Aperture_Synthesis.png)

Source fluxes are approximate planning values (see *Source data* in LICENSING.txt): check current values before an observation.

## Checking the download

`SHA256SUMS.txt` lists the SHA-256 checksum of every file of the release (`sha256sum -c SHA256SUMS.txt`).

Tested on Windows 10: the installation self-test, and the window, tabs, manuals and disclaimer of the Standalone version. The .grc file was compiled and run in GNU Radio 3.10.12, without a screen: the window opened with all its tabs, and the live output ran at the set rate. Please report anything that does not work.

## Credits

The Interferometry Simulator is an independent implementation - no code from the following programs has been copied or included - but their features and their way of teaching interferometry inspired it, and their authors are gratefully acknowledged:

- **Joachim Koeppen** (Kiel) - [Radio Interferometer Explorer](https://portia.astrophysik.uni-kiel.de/~koeppen/JS/InterferometerExplorer.html)
- **Nuria McKay, Derek McKay and Mark Wieringa** - [Virtual Radio Interferometer (VRI)](https://www.narrabri.atnf.csiro.au/astronomy/vri.html)
- **Cormac Purcell** - [Friendly VRI](https://crpurcell.github.io/friendlyVRI)
- **Ivan Marti-Vidal** - [APSYNSIM](https://launchpad.net/apsynsim) (arXiv:1706.00936)
- The Standalone installer, start, check and offline-bundle files are adapted from Andrew Thornett's RadioScope. Developed with the assistance of Claude AI (Anthropic).

## Version history

- **V1.7** (24 Dec 2026) - the contact address is now contact@astronomy.me.uk everywhere. No change to the simulation.
- **V1.6** (9 Dec 2026) - permanent BETA status and disclaimer in the program (BETA notice at the top of the window, Disclaimer page on the Licence and credits tab), in the manuals (chapter 10.4) and in DISCLAIMER.txt; feedback address contact@astronomy.me.uk with a Feedback... button; files renamed to Name_Vx.y_DDMMYY. No change to the simulation.
- **V1.5** (18 Nov 2026) - multi-dish summed output: a Fringes view with the output of every baseline and their sum, the noise-free sum, the in-phase envelope and the SNR of the sum; the sum can go to the live output and is added to the CSV data.
- **V1.4** (17 Nov 2026) - GNU Radio version: the deprecated Throttle block removed; the Simulated correlator output block paces itself.
- **V1.3** (16 Nov 2026) - Standalone installer rebuilt on RadioScope's scripts; installation self-test; manuals in Word and inside the program; AGPL-3.0-only with the licence texts embedded; full credits.
- **V1.2** (16 Nov 2026) - Standalone version added.
- **V1.1** (16 Nov 2026) - first release (GNU Radio version).

The full history is in `README.txt`.

---
Lichfield Radio Observatory - Andrew Thornett - [astronomy.me.uk](https://astronomy.me.uk) - contact@astronomy.me.uk
