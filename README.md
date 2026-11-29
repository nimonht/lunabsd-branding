# lunabsd-branding

All of LunaBSD's artwork: the logo and wordmark, the wallpapers (day and
night), the boot menu pictures, the KDE Plasma wallpaper package and the
terminal logo. It is the `branding/` of the LunaBSD tree (put together by
[lunabsd-setup](https://github.com/nimonht/lunabsd-setup)'s `tools/compose.sh`),
installed by lunabsd-setup's `lib/branding.sh`.

Everything here is drawn by `make-art.py`: change it, run it, commit what
it writes (`python3 make-art.py`; needs Pillow, fontTools, rsvg-convert and
IBM Plex Sans and Mono). The rules (colours, type, where each piece is used):
[docs/BRANDING.md](docs/BRANDING.md).
Keep the file names, or change lunabsd-setup's `lib/branding.sh` with them.

License: BSD 2-Clause.
