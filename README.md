# mpv Festival Logo

A small Lua script for [mpv](https://mpv.io) (Windows) that shows a festival logo on the opening screen, based on today's date.

- **Opening screen (no file loaded):** today's festival logo shows centered, with the text "Drop files or URLs here to play".
- **Playing a video:** nothing is drawn over the video.
- Outside festival dates, mpv behaves normally.

<img width="710" height="691" alt="Pongal logo" src="https://github.com/user-attachments/assets/7878f4b3-77db-4aee-87f4-cf6c9ad9e81e" />

<img width="832" height="555" alt="Christmas logo" src="https://github.com/user-attachments/assets/65dedd12-fc7d-43e9-a080-0ace97179667" />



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
│   └── festival.lua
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
4. Add these lines to `mpv.conf` so the idle window stays open and transparent areas show a solid black background instead of a checkerboard:
   ```
   idle=yes
   force-window=yes
   background=color
   background-color="#000000"
   ```
   (Older mpv builds use `alpha=blend` instead of `background`. Newer `gpu-next` builds removed it.)
5. Close mpv completely and reopen it with no file.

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

## Notes

- Use PNGs with a real transparent background (run AI-generated images through a background remover).
- Landscape images fit the opening screen best.
- Dates sourced from 2027 Indian holiday calendars. Eid depends on moon sighting.
