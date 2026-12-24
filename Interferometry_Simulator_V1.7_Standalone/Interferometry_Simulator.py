#!/usr/bin/env python3
# SPDX-License-Identifier: AGPL-3.0-only
# Part of the Interferometry Simulator - Copyright (C) 2026 Andrew Thornett. GNU AGPL-3.0: see LICENSE.txt.
"""Interferometry Simulator - Standalone version (no GNU Radio needed).

    python Interferometry_Simulator.py              start the program
    python Interferometry_Simulator.py --selftest   check the installation, then exit
    python Interferometry_Simulator.py --version    print the version
"""
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "simulator"))
import ifsim  # noqa: E402

if __name__ == "__main__":
    sys.exit(ifsim.main(sys.argv))
