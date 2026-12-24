# SPDX-License-Identifier: AGPL-3.0-only
# Part of the Interferometry Simulator - Copyright (C) 2026 Andrew Thornett. GNU AGPL-3.0: see LICENSE.txt.
# Adapted from RadioScope's offline_bundle.py (same author).
"""Interferometry Simulator V1.7: helper for Make_Offline_Bundle (Windows .bat and Linux/macOS .sh).

    python offline_bundle.py finish <bundle folder> <prefix> <pkgs folder> [<pkgs folder> ...]

Run with the Python of the temporary Miniforge the bundle maker installed (<prefix>), after it has installed
everything. It
  1. copies every package archive (.conda / .tar.bz2) the installation used into <bundle>/pkgs, so that
     the bundle holds all of them;
  2. copies each package's licence files into <bundle>/licences/<package>/;
  3. writes <bundle>/packages_licences.csv (name, version, build, licence, file, source) and
     <bundle>/SOURCES_AND_LICENCES.txt (what the bundle contains, its licences and where the source of each
     package is, with the offer of source that the GPL and LGPL ask for);
  4. removes the unpacked package folders from <bundle>/pkgs, keeping only the archives.
"""
import csv
import glob
import json
import os
import shutil
import sys
import datetime

NOTICE = """Interferometry Simulator offline bundle - contents, licences and source code
==============================================================================

Made {when} by Make_Offline_Bundle for the Interferometry Simulator Standalone {version}
on {plat}. {n} conda packages and {w} Python wheels.

This folder holds copies of free and open-source software made by other people, so that
the Interferometry Simulator Standalone can be installed without an internet connection:

  Miniforge3 installer   Miniforge (conda-forge), BSD-3-Clause licence.
  pkgs/                  the conda-forge packages the installer installs, unchanged, as
                         downloaded from https://conda.anaconda.org/conda-forge. Each archive
                         also contains its own licence (info/licenses) and its recipe (info/).
  licences/              the licence files of every package, copied out of the archives.
  packages_licences.csv  every package: name, version, build, licence, file and where its
                         source code is.
  packages_explicit.txt  the exact list the installer installs (conda "explicit" format).

None of these packages is part of the Interferometry Simulator, and none was changed. Each
one keeps its own licence; the simulator's own licence (GNU AGPL-3.0) is in LICENSE.txt and
LICENSING.txt.

Source code
-----------
Most packages have permissive licences (BSD, MIT, Apache, PSF, ...). Some have the GNU GPL or
LGPL (for example PyQt5 and Qt; see the "licence" column
of packages_licences.csv). For every package:

  - the conda-forge recipe, with the address of the exact upstream source it was built from,
    is at https://github.com/conda-forge/<name>-feedstock (the "source" column), and inside
    the package archive in info/recipe;
  - the upstream source archive is the one named in that recipe.

Written offer: for at least three years after this bundle was given to you, whoever gave it
to you will, on request and for no more than the cost of making and sending a copy, provide
the complete corresponding source code of any GPL- or LGPL-licensed package in it. For bundles
made and given out by Andrew Thornett, ask him (contact details in LICENSING.txt).
"""


def main():
    if len(sys.argv) < 5 or sys.argv[1] != 'finish':
        print(__doc__)
        return 2
    bundle, prefix, pkg_dirs = sys.argv[2], sys.argv[3], sys.argv[4:]
    out_pkgs = os.path.join(bundle, 'pkgs')
    lic_root = os.path.join(bundle, 'licences')
    os.makedirs(out_pkgs, exist_ok=True)
    os.makedirs(lic_root, exist_ok=True)
    version = '?'
    try:
        here = os.path.dirname(os.path.abspath(__file__))
        for line in open(os.path.join(here, 'ifsim.py'), encoding='utf-8'):
            if line.startswith('FILE_TAG = '):
                version = line.split('=', 1)[1].strip().strip("'\"")
                break
    except OSError:
        pass

    rows = []
    missing = []
    for meta in sorted(glob.glob(os.path.join(prefix, 'conda-meta', '*.json'))):
        try:
            m = json.load(open(meta, encoding='utf-8'))
        except (OSError, ValueError):
            continue
        name, ver, build = m.get('name', ''), m.get('version', ''), m.get('build', '')
        fn = m.get('fn') or ''
        stem = fn[:-6] if fn.endswith('.conda') else (fn[:-8] if fn.endswith('.tar.bz2') else fn)
        # 1. the archive into the bundle
        have = os.path.exists(os.path.join(out_pkgs, fn)) if fn else False
        if not have:
            for d in pkg_dirs:
                src = os.path.join(d, fn)
                if fn and os.path.exists(src):
                    shutil.copy2(src, os.path.join(out_pkgs, fn))
                    have = True
                    break
        if not have:
            missing.append(fn or name)
        # 2. licence files (from an unpacked package folder, wherever it is)
        for d in [out_pkgs] + pkg_dirs:
            ld = os.path.join(d, stem, 'info', 'licenses')
            if stem and os.path.isdir(ld):
                dst = os.path.join(lic_root, name)
                if os.path.isdir(dst):
                    shutil.rmtree(dst)
                shutil.copytree(ld, dst)
                break
        rows.append({'name': name, 'version': ver, 'build': build, 'licence': m.get('license', ''),
                     'file': fn, 'source': 'https://github.com/conda-forge/%s-feedstock' % name})

    wheels = sorted(os.path.basename(p) for p in glob.glob(os.path.join(bundle, 'wheels', '*')))
    for w in wheels:
        rows.append({'name': w.split('-')[0], 'version': w.split('-')[1] if '-' in w else '', 'build': 'wheel',
                     'licence': 'see https://pypi.org/project/%s/' % w.split('-')[0], 'file': 'wheels/' + w,
                     'source': 'https://pypi.org/project/%s/#files' % w.split('-')[0]})
    with open(os.path.join(bundle, 'packages_licences.csv'), 'w', newline='', encoding='utf-8') as fh:
        wr = csv.DictWriter(fh, fieldnames=['name', 'version', 'build', 'licence', 'file', 'source'])
        wr.writeheader()
        wr.writerows(rows)

    with open(os.path.join(bundle, 'SOURCES_AND_LICENCES.txt'), 'w', encoding='utf-8') as fh:
        fh.write(NOTICE.format(when=datetime.datetime.now(datetime.timezone.utc).strftime('%Y-%m-%d %H:%M UTC'), version=version,
                               plat=sys.platform, n=len(rows) - len(wheels), w=len(wheels)))

    # 4. keep only the archives in pkgs
    for p in os.listdir(out_pkgs):
        full = os.path.join(out_pkgs, p)
        if os.path.isdir(full):
            shutil.rmtree(full, ignore_errors=True)
    for p in ('urls', 'urls.txt'):
        try:
            os.remove(os.path.join(out_pkgs, p))
        except OSError:
            pass

    size = sum(os.path.getsize(os.path.join(dp, f)) for dp, _, fs in os.walk(bundle) for f in fs)
    print('  %d conda packages, %d wheels, %.0f MB in %s' % (len(rows) - len(wheels), len(wheels), size / 1e6, bundle))
    if missing:
        print('  WARNING: no archive found for: ' + ', '.join(missing))
        print('  The offline installation will fail for these. Run the bundle maker again.')
        return 1
    return 0


if __name__ == '__main__':
    sys.exit(main())
