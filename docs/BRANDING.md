# LunaBSD look and feel

How LunaBSD looks, and where each piece comes from. All artwork is
original and drawn from code by [`make-art.py`](../make-art.py):
change the script, run it, commit what it writes.

```sh
python3 make-art.py     # needs Pillow, fontTools, rsvg-convert, IBM Plex
```

## The idea

Printed matter on an instrument: a parchment page with a fine measuring
grid, dark ink, thin rules, square markers, and menus where the chosen line
is swept in ink. The installer's interaction language is inspired by the
menus of NieR:Automata (no assets of the game are used: the palette, shapes,
type and code are LunaBSD's own). Restraint over decoration: one mark, one
grid, one accent colour that only appears when something is dangerous.

## The mark

A crescent inside an instrument ring, with one small square on the ring and
two short ticks (west and south). The crescent is the moon (Luna); the ring
and ticks make it an instrument rather than a picture; the square is the
marker that recurs everywhere in the interface.

| File | Use |
|---|---|
| `lunabsd-logo.svg` | the mark, ink: light backgrounds |
| `lunabsd-logo-reverse.svg` | the mark, paper: dark backgrounds |
| `lunabsd-logo-small.svg` | 16 to 32 px: crescent and square only (the ring would blur) |
| `lunabsd-wordmark.svg` | LUNABSD: LUNA in Plex Sans Medium, BSD in Light, tracking 0.32 em, outlined |
| `lunabsd-lockup.svg`, `-reverse.svg` | mark, a rule, the wordmark |

Keep clear space of a quarter of the ring's diameter around the mark. Do not
recolour it other than ink or paper, add effects, or redraw the crescent.

## Colour

| Token | Hex | Use |
|---|---|---|
| Parchment | `#D1CDB7` | page background |
| Grid | `#CAC5AE` | the 8 px grid on parchment |
| Paper | `#DCD8C0` | raised surfaces (panels, fields); text on ink |
| Weak | `#BAB5A1` | hard offset shadows, washes, quiet rules |
| Soft | `#58544A` | secondary text (4.7:1 on parchment) |
| Ink | `#454138` | text, header strips, chosen rows, rules (6.4:1) |
| Signal | `#8A3322` | erasing a disk, errors (5.1:1) |
| Ochre | `#5E4A1C` | limitations, notes that need attention (5.3:1) |
| Night | `#211F1A` | dark backgrounds (night wallpaper, terminal) |

Text colours meet WCAG AA (4.5:1) on parchment and on paper. Status is never
colour alone: it is also a word (OK, NOTE, LIMITED, NO) or a shape.

## Type

IBM Plex Sans (interface) and IBM Plex Mono (codes, sizes, progress, logs);
both under the SIL Open Font License, packaged by FreeBSD as `plex-ttf`.
Capitals with wide tracking for short labels and titles only; sentence case
for everything people read.

## Where it appears

| Place | What | Source |
|---|---|---|
| Boot menu | The name and the crescent: PNG pictures on a framebuffer console (UEFI, see below), ASCII on a text console (BIOS, serial line; the moon in colour, plain without it) | `loader/` (`brand-luna.lua`, `logo-luna.lua`, `lunabsd-brand.png`, `lunabsd-logo.png`), all written by `make-art.py` |
| Live USB and installer | the whole design system | `installer/qml/` |
| Desktop | wallpaper: parchment by day, night with a dark colour scheme (Plasma's `images_dark`) | `lunabsd-wallpaper*.jpg` |
| Login screen | parchment wallpaper as SDDM background | `lib/branding.sh` |
| About this System | name, logo, website | `/etc/xdg/kcm-about-distrorc` |
| Terminal | fastfetch logo (blocks and braille, two colours) and key colours | `fastfetch-logo.txt`, `files/shell/fastfetch.jsonc` |
| `os-release` | `NAME=LunaBSD`, `ID=lunabsd`, `ID_LIKE=freebsd`, `LOGO=lunabsd` | `files/rc.d/lunabsd_osrelease` |

## The boot menu

FreeBSD 15.1's loader runs `efi_max_resolution="1x1"` by default. That does
not keep the screen in text mode: it skips every graphics mode (none is that
small), so the loader changes nothing and stays in the mode the firmware is
already in, usually the panel's own. On a real UEFI computer the menu is
therefore drawn on a framebuffer, with `lunabsd-brand.png` and
`lunabsd-logo.png`. The ASCII rows (`brand-luna.lua`, `logo-luna.lua`) are
for text consoles: BIOS, a serial line, and also a UEFI console that lists a
serial port next to the screen (the loader then keeps its text console;
OVMF in a virtual machine does that, which is why screenshots of such
machines show the ASCII rows). Read from the loader's source
(`stand/efi/loader/framebuffer.c`, `stand/efi/libefi/efi_console.c`,
releng/15.1) and seen in QEMU/OVMF screenshots at 1920x1080 and 1360x768
without a serial port (`lunabsd-iso/tests/vm/bootmenu-shot.sh`); not yet on
real hardware after the fix.

The wordmark is fitted to the picture (375 x 100, as FreeBSD's own brand
picture, with a 12 px margin) and `make-art.py` stops when any ink reaches the
first or last two columns or rows of either picture: the loader only scales
the picture, so what is cut off inside it stays cut off (the final D was
missing on real hardware once). The logo needs no colour: without colour
(`loader_color=NO`) the same rows come out as plain characters and the loader
keeps them, instead of falling back to FreeBSD's own logo.

## The terminal logo

What `fastfetch` shows (two colours: the moon in paper, the ring in a
darker tone; generated, like everything else, from the mark's geometry):

```
           ⣀⡤⠤⠖⠒⠒⠒⠒⠲⠤⢤⣀
       ⢀⡤⠚⠉            ⠉⠓⢤⡀
     ⢀⠔⠉   ⣀▄⡶⠂            ⢠⣤⣤
    ⡴⠃  ⢀▄███              ⠸⠿⠿
   ⡞   ▄████                  ⢰
  ⡼   █████⡇                   ⢧
 ⢠⠇  ⢸█████⡇                   ⠸⡄
 ⢸   ███████                    ⡇
 ⢸   ███████▄                   ⡇
 ⠘⡆  ⢸████████⡀                ⢰⠃
  ⢳   ██████████▄⡀        ⣀⡔   ⡞
   ⢧   ▀██████████████████▀   ⡼
    ⠳⡄  ⠈▀██████████████▀⠁  ⢠⠞
     ⠈⠢⣀   ⠉▀████████▀⠉   ⣀⠔⠁
       ⠈⠓⢤⣀            ⣀⡤⠚⠁
           ⠉⠓⠒⠦⠤⠤⠤⠤⠴⠒⠚⠉
```

## The installer's components

`installer/qml/`: `Panel` (paper, ink header strip, hard offset shadow),
`MenuRow` (square marker; band above and below on hover; ink sweep when
chosen), `LButton` (the same sweep), `LField` (label above, problem below),
`Segmented`, `LSlider` (ruled, square handle), `StatusTag`, `Meter`
(segments), `Busy`, `PageHeader` (light wide capitals, offset shadow,
decoding into place), `LPage` (margins, scrolling, entrance). Colours and
fonts are defined once, at the top of `Main.qml`.
