# WLED Preset Groups

A preset-only interface for [WLED](https://kno.wled.ge/), in a single HTML file you upload to
the device itself. No app, no server, no recompiling — WLED serves it like any other file.

Sort your presets into your own groups (Fast, Slow, Ambient, Christmas…), then pick one with a
tap. Built for phones and tablets: big touch targets, light and dark themes, and a live preview
of the strip.

**[Live demo](https://j0nz.github.io/wled-preset-groups/pset.htm)** — the page falls back to
demo data when it can't find a WLED device, so you can try the whole interface in your browser
before installing anything.

<!-- Screenshots: drop phone.png and tablet.png in docs/ and uncomment
![Phone](docs/phone.png)
![Tablet](docs/tablet.png)
-->

## Install

1. Download **`pset.htm`** from the [latest release](../../releases/latest).
2. Open WLED, click **Files** in the main interface, and upload `pset.htm`.
3. Open `http://<your-wled>/pset.htm`.

On iOS or Android, use *Add to Home Screen* to get a full-screen app.

### Older WLED versions

The **Files** button arrived in WLED **0.16** — that's the version to be on. On anything older,
go to `http://<your-wled>/edit` in your browser and upload the file there.

The minimum is WLED **0.11**, which is where presets moved into `/presets.json`. Below that the
page has nothing to read.

## What it does

**Groups.** Presets stay where they are on the device — the grouping lives in this page, so
nothing you do here can disturb your presets or your WLED config. Create groups in the settings
menu, add presets to them, drag them into the order you want.

**One scroll, or one group.** By default every group is on screen as its own section, so you can
run a fast pattern and then go looking through the slow ones without switching modes. Tap any
group heading to see only that group; tap **Show all** to come back. On tablets a group rail sits
on the left; on phones the same list is a row of chips.

**Recent.** The last eight presets you picked, newest first, at the top. Auditioning a few looks
and jumping back is one tap.

**Search.** The magnifier filters every preset by name.

**Peek.** A live preview of the strip along the top, streamed from WLED over its websocket. It
dims with your brightness and fades out when the lights are off, so it shows what the LEDs are
actually doing.

**Playlists** are picked up automatically and marked with a ▶ badge, and there's a Playlists
filter alongside your groups.

**Themes.** Light, dark, or follow the system. Twelve accent colours and four dark backgrounds
including a true-black one for OLED panels. The theme is applied before the page paints, so a
dark install never flashes white on reload.

Also: power, a brightness slider, a now-playing line, and the device's mDNS address in the header
(tap to copy).

## Settings and backup

Your groups live in the browser's local storage, so each phone or tablet keeps its own copy.

To share one set of groups across devices, turn on **Keep a copy on the device** in settings.
That writes `/pgroups.json` to the WLED filesystem, and any new browser that opens the page picks
it up automatically. There's also **Save to device** / **Load from device** for doing it manually,
and JSON export/import if you'd rather move it by hand.

## Building from source

Edit `pset.max.htm` — the readable version. Then, with Perl available (Git Bash, WSL, macOS,
Linux):

```sh
sh build.sh
```

That strips comments and whitespace into `pset.htm`, which is the file you upload. The minifier
never renames identifiers or joins statements, so the built file behaves identically to the
source.

`pset.htm` is about 47 KB. Gzipping it to ~12 KB works in principle — WLED prefers a `.gz` when
one exists — but whether the browser gets the right `Content-Encoding` header depends on your
build's web server version, and on at least some builds it doesn't. The plain file is the
supported path.

## Requirements

- WLED 0.16 or newer recommended, 0.11 minimum
- ESP32 or ESP8266 — it's just a file on the filesystem
- Any modern mobile or desktop browser

## Licence

MIT — see [LICENSE](LICENSE).

Not affiliated with the WLED project. It only talks to WLED's public JSON API
(`/presets.json`, `/json/state`, `/json/info`) and its websocket.

## How this was built

This was written by AI. The code came out of a back-and-forth with Claude (Anthropic's Claude
Opus 5, run through Claude Code): I described the interface I wanted, Claude wrote and revised it,
and I tested each round on my own WLED hardware.

Treat it the way you'd treat any code from a stranger on the internet. It's MIT licensed and comes
with no warranty. It only uses WLED's documented JSON API and doesn't modify your presets or your
WLED configuration — its own settings live in your browser, and optionally in a separate
`/pgroups.json` on the device. The source is one readable file, `pset.max.htm`, if you'd like to
look before you upload.

## Author

Made by j0nz. Bugs and ideas: open an issue, or email <wled@hall.co.nz>.
