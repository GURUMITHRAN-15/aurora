# Third-party software AURORA uses

AURORA's own code is MIT licensed (see LICENSE). It installs these packages from PyPI (not included in this repository).
**Licences below are from general knowledge and have NOT been checked against the installed versions - before a public
release, open each package's PyPI page (or run `pip show <name>`) and confirm.**

| Package | Used for | Licence (to confirm) |
|---|---|---|
| PySide6 (Qt for Python) | windows and drawing | LGPL-3.0 / GPL / commercial - LGPL applies when you use the normal PySide6 package and do not modify Qt; the PyInstaller folder build keeps Qt as separate DLLs, which is the LGPL-friendly way |
| numpy | audio analysis | BSD-3-Clause |
| Pillow | album-art colours, logo generation | MIT-CMU (HPND) |
| psutil | finding the Spotify process | BSD-3-Clause |
| proc-tap | per-process audio capture | **check** |
| winrt-* (pywinrt) | Windows media session | MIT (check) |

Lyrics come from the community service lrclib.net at run time and are cached on the user's own PC; no lyrics are shipped.
AURORA is not affiliated with or endorsed by Spotify. "Spotify" is a trademark of its owner.
