# mpv Festival Logo

A small Lua script for [mpv](https://mpv.io) (Windows) that shows a festival logo on the opening screen, based on today's date.

- **Opening screen (no file loaded):** today's festival logo shows centered, with the text "Drop files or URLs here to play".
- **Playing a video:** nothing is drawn over the video.
- Outside festival dates, mpv behaves normally.

## Festivals included (2027 dates)

| Festival | Dates | Image file |
|---|---|---|
| Pongal / Makar Sankranti | Jan 13-16 | `pongal.png` |
| Republic Day | Jan 25-26 | `republic.png` |
| Maha Shivaratri | Mar 5-6 | `shivaratri.png` |
| Eid al-Fitr (approx.) | Mar 9-11 | `eid.png` |
| Holi | Mar 21-23 | `holi.png` |
| Ugadi | Apr 6-7 | `ugadi.png` |
| Tamil New Year / Vishu / Baisakhi | Apr 13-14 | `newyear.png` |
| Ram Navami | Apr 15 | `ramnavami.png` |
| Independence Day | Aug 14-15 | `independence.png` |
| Raksha Bandhan | Aug 16-17 | `rakhi.png` |
| Krishna Janmashtami | Aug 24-25 | `janmashtami.png` |
| Ganesh Chaturthi | Sep 3-5 | `ganesh.png` |
| Onam | Sep 10-12 | `onam.png` |
| Navratri | Sep 30 - Oct 8 | `navratri.png` |
| Dussehra | Oct 9-10 | `dussehra.png` |
| Diwali | Oct 27-31 | `diwali.png` |
| Christmas | Dec 20-26 | `christmas.png` |

A festival without an image file is simply skipped, so you can add images over time.

## Folder layout

```
%APPDATA%\mpv\
├── mpv.conf
├── scripts\
│   ├── festival.lua
│   └── modernz.lua          (if you use ModernZ)
├── script-opts\
│   └── modernz.conf
└── festivals\
    ├── pongal.png
    ├── diwali.png
    └── christmas.png ...
```

`festivals` sits **next to** `scripts`, not inside it. Anything inside `scripts` is loaded by mpv as a script.

## Install

1. Open `C:\Users\<your-name>\AppData\Roaming\mpv\` (create folders if missing).
2. Put `festival.lua` in `scripts\`.
3. Put your PNG files in `festivals\`.
4. Copy `mpv.conf` to the `mpv` folder. If you already have one, merge the lines below into it.
5. If you use ModernZ, copy `modernz.conf` into `script-opts\` (the folder name is `script-opts`, with a hyphen and no space).
6. Close mpv completely and reopen it with no file.

## Config files

**mpv.conf**
```
osc=no
border=no
idle=yes
force-window=yes
background=color
background-color="#000000"
```
- `osc=no` and `border=no` are for ModernZ.
- `idle=yes` and `force-window=yes` keep the window open with no file.
- `background=color` shows black behind transparent PNGs. Older mpv builds use `alpha=blend` instead (newer `gpu-next` builds removed it).

**script-opts\modernz.conf**
```
idlescreen=yes
greenandgrumpy=yes
```
- `idlescreen=yes` shows ModernZ's normal mpv logo when no festival matches today.
- `greenandgrumpy=yes` turns off ModernZ's own December Santa hat so it doesn't clash with the Christmas image. Set it to `no` to keep it.

## Update dates

Edit the `festivals` table at the top of `festival.lua`:

```lua
{"01-13", "01-16", "pongal.png"},   -- {start "MM-DD", end "MM-DD", image}
```

Lunar festivals (Diwali, Holi, Pongal, Onam, Ganesh Chaturthi, etc.) move every year, so update them yearly. Republic Day, Independence Day, Tamil New Year and Christmas are the same each year. Keep the ranges from overlapping (the first match wins).

## Settings

| What | Where | How |
|---|---|---|
| Logo size | `video-zoom=-2` in `festival.lua` | `-1` bigger, `-3` smaller |
| Hint text | end of `hint.data` | edit the words |
| Hint position and size | `\pos(640,650)`, `\fs32` | y max is 720 |

## Test today

Temporarily widen a date range to include today, then restore it.

## Troubleshooting

- **Nothing shows:** press `` ` `` in mpv to open the console and look for red errors.
- **Checkerboard background:** check `background=color` is in `mpv.conf` (lowercase), the file is not `mpv.conf.txt`, then restart mpv. Test live with `set background color`.
- **`Error parsing option alpha`:** your mpv no longer has `alpha`. Use `background=color`.
- **`Cannot find main.*` error:** a folder is inside `scripts\`. Move `festivals` out.
- **`Error parsing option`:** mpv option names are lowercase (`osc=no`, not `OSC=no`).
- **ModernZ users:** the Christmas hat in ModernZ's own idle logo is separate from this script.

<img width="560" height="627" alt="image" src="https://github.com/user-attachments/assets/1b682969-1dcc-46f7-90a5-e2975f64d325" />
<img width="596" height="481" alt="image" src="https://github.com/user-attachments/assets/a108dc3f-1f14-4cc6-8f03-2aee255a2e25" />
<img width="830" height="557" alt="chrimmaspng" src="https://github.com/user-attachments/assets/6bf6ffad-3c41-4e80-82ac-8b1f1c58cf9e" />



## Notes

- Use PNGs with a real transparent background (run AI-generated images through a background remover).
- Dates sourced from 2027 Indian holiday calendars.
