![AURORA](aurora/assets/wordmark.png)

# AURORA - animated lyrics + audio-reactive glow for Spotify on Windows

Personal learning project. A floating window shows synced lyrics for whatever Spotify desktop is playing,
timed from Spotify's own playback position. A soft glow around your screen edges pulses with Spotify's bass and beats (Spotify audio only).

## Run it (Windows, Python 3.11+)

Double-click **run_aurora.bat** (installs the packages the first time only, then starts AURORA), or:

    python -m pip install -r requirements-windows.txt
    python -m aurora.windows.app

Open the Spotify **desktop app** and play something. Controls (click the window once first):

| Key | Does |
|---|---|
| Left arrow | lyrics appear 0.1 s EARLIER (use if they feel late) |
| Right arrow | lyrics appear 0.1 s LATER (use if they feel early) |
| R | reset timing offset |
| Esc | quit (or Ctrl+C in the console) |
| Drag | move the window |

## The settings window

A window opens at start (closing it keeps AURORA running in the system tray; tray menu: Open settings / Quit).

The header shows the album cover (tinted from its colours), the song in a big serif title, "artist - album" and status chips.

| Tab | What you can change |
|---|---|
| (header buttons) | Previous / Play-Pause / Next for Spotify, and **Open Spotify** |
| Display | **Start display mode**, Open as (Full screen / Window), Open on (mouse / main / other screen), 4 layouts, Lyrics position (Centered / Lower / Upper), **Background art** (Particles, Warp, Ripples, Liquid, Vinyl, Disco ball, Mosaic, None - live previews) and Mosaic sliders (flip speed, tile brightness, tiles that flip, tile size) |
| Lights | Lights on/off, **8 light styles**, **Colours** (Album art / Preset: Neon, Sunset, Ocean, Ember, Forest, Candy, Ice, Mono / Custom: 4 colours you pick / Rainbow), **Beat sync** (Listen to sound / Tap tempo / Off, with a Tap button; key T in display mode), brightness, smoothness |
| Lyrics | Lyrics window on/off, click-through, **Subtitles** on/off, **Calm lyrics** (removes all motion/blur from any style), 15 animation styles (Plain = no animation; Karaoke, Beat pulse, Fade, Typewriter, Bounce, Focus blur, Cascade, Roll, Rise, Wave, Ignite, Spotlight, Slide, Flip), **Highlight the word being sung** (Marker / Glow / Underline / Off), timing |
| Shortcuts | The keys that work in display mode and the lyrics window (system-wide hotkeys are not built) |
| General | Start with Windows (hidden in the tray), privacy summary, settings file location, Quit |

**Word highlighting is an estimate** unless the lyrics file has word timing: lines are timed exactly from Spotify's position, but
inside a line the "word being sung" is spread by word length. Subtitle styles and background art show in display mode; the small
floating lyrics window keeps its plain look.

Every change applies immediately and is saved to `~/.aurora/settings.json` (timing offset included, so it is remembered).
Turning the lights off stops the audio capture completely.

Command-line options override the saved settings for that run only: `--no-glow`, `--glow-strength 1.5`, `--glow-fps 30`,
`--click-through`, `--width 1200`, `--height 260`, `--no-settings` (start straight into the tray).

## Smoothness and comfort

Light styles crossfade when you switch, display-mode layouts crossfade and the screen fades in, all timers use precise
pacing (the default Qt timer jitters, which looks like stutter), lights default to 45 fps (15-60; lower it if your PC feels
slow), every settings tab scrolls and the window fits small screens, and closing the settings window tells you AURORA is
still in the tray. Frame rate and CPU use on your PC have not been measured yet.

## Display mode

A full-screen black screen with the lights behind and the lyrics in front. Start it from the Display tab, the tray menu,
or `python -m aurora.windows.app --display`. Layouts: **Lyrics** (big centred lines), **Cover + lyrics** (cover, title,
lyrics below), **Split** (cover left, lyrics right), **Cinematic** (black widescreen bars, one very large line).
On two screens it can fill one while the other keeps its edge lights. Keys: Esc leave, Space play/pause, N next,
P previous, L next layout, 1-4 pick a layout, Left/Right timing. Move the mouse to show on-screen buttons
(previous / play-pause / next / layout / exit); they fade after a few seconds. The floating lyrics window hides while
display mode is open and comes back when you leave.

## The lights

Lights are painted on every screen, click-through, never taking focus. They react to Spotify's bass, beats, treble and a
24-bar spectrum, fade out on pause/silence, and use a colour palette derived from the song (album-art colours come later).
Audio is captured from Spotify's process only, analysed in memory, never stored or sent anywhere. If capture is
unavailable (old Windows, missing package) the lyrics still run and the settings window says why.

Lyrics window keys (click it first): Left/Right = timing, R = reset, Space = play/pause, N = next, P = previous, Esc = quit app, drag = move.

## NEW: audio probe - hear ONLY Spotify (step 1 of the lighting)

Double-click **run_audio_probe.bat** (or `python -m aurora.windows.audio_probe`) while a song plays in Spotify.
It lists Spotify's processes, finds the one that carries the sound, then shows live bars:

    bass ########............  mid ####..............  treble ##..............  <<BEAT>>

Check: (1) bars move with the music, (2) `<<BEAT>>` lands on kick drums, (3) play a YouTube video or other sound
at the same time - the bars must follow **Spotify only**, (4) pause Spotify - bars must drop to nothing.
At the end it prints a summary; send it to me with anything odd. Uses Windows per-process capture
(Windows 11 / build 20348+) through the `proc-tap` package. Audio is analysed in memory only.
The probe prints the audio format the package reports (e.g. `48000 Hz, 2 ch, 16-bit int`); it adapts to int16/int24/int32/float32,
and to both proc-tap APIs (`ProcessAudioCapture` in 1.x, `ProcTap` in 0.x). Your installed 1.1.1 only has `ProcessAudioCapture`.

## What you will see in the lyrics window

| Situation | Window shows |
|---|---|
| No Spotify session | "Open Spotify and play a song" |
| Looking up lyrics | "Finding lyrics..." |
| Synced lyrics, line-level | current line eases in; previous/next lines dimmed |
| Synced lyrics, word-level | words light up one by one |
| Instrumental break | a music note |
| Only plain (unsynced) lyrics exist | "No synced lyrics for this song" (we never fake timing) |
| Nothing found | "No lyrics found" |
| LRCLIB unreachable | "Couldn't reach the lyrics service - retrying" (retries every 30 s) |

## Honest status

| Part | Tested? |
|---|---|
| LRC parsing, timeline, playback clock, event tracker | Yes - unit tests |
| LRCLIB client, matching rules, cache | Yes - against a FAKE LRCLIB (the real one was unreachable from my workspace) |
| Engine (polling, background lookup, retries, stale-result protection) | Yes - with a fake Spotify |
| Layout (positions, text fitting, word placement, fades) | Yes - unit tests |
| Qt window code | Only against a stand-in for PySide6 (catches my typos/logic, not real Qt behaviour) |
| Audio analysis (bass/mid/treble, beat detection) | Yes - synthetic audio: tones, kick patterns, noise, volume changes, chunking |
| Audio hand-off pipeline + probe logic | Yes - with a fake capture library |
| Real per-process Spotify capture (`audio_capture.py`) | **Not yet run by anyone** - needs your audio probe run |
| Reading Spotify from Windows (`smtc.py`) | **Confirmed working by you** (probe output) |
| Glow dynamics, 8 light styles (shapes, colours, animation), settings file, capture-process manager | Yes - unit tests with synthetic frames and fake processes |
| The real lyrics window on screen | **Confirmed working by you** |
| Album-cover colours (Windows thumbnail -> Pillow -> palette) | Palette maths and decoding: yes (synthetic covers, real PNG/JPEG). Reading the cover from Windows (`SpotifySource.thumbnail`): **not run by anyone** |
| The real lights, settings window and display mode on screen | **Not yet run by anyone** - first run is the test. The Qt code is only tested against a permissive stand-in (it catches wiring mistakes, not real Qt look or behaviour) |

about 720 automated tests: `python -m unittest discover -s tests -t . -v`

## Privacy

Audio is not captured at all in this build. To get lyrics, title, artist, album and duration (plus your IP
address) are sent to lrclib.net with the User-Agent `AURORA/0.1 (personal learning project)`. Results are cached in
`~/.aurora/lyrics_cache.db` (found: 30 days, not found: 1 day). No accounts, no analytics.

## Tools

    python -m aurora.windows.probe --lyrics        # console view of position drift + lyrics
    python scripts/lookup_lyrics.py "Title" "Artist" --duration 215
    python scripts/lyrics_demo.py samples/sample_word.lrc

## Known limits

- Windows reports Spotify's position about every 5 s; we extrapolate in between (measured drift: ~8 ms).
- Word-by-word highlighting only for songs where LRCLIB has word-level timing (few; line-level is typical).
- Same song twice in a row is treated as one track.
- Very long lyric lines shrink, then truncate with "...".
- If lyrics are consistently early or late for you, use the arrow keys; the offset is not saved between runs yet.

## Next

1. Fix whatever the first real run shows (display mode, album colours and the settings window have never run on a real PC).
2. Manual lyric search, smooth scrolling and richer lyric animations, log file, sensitivity control.
3. Global shortcuts, start with Windows, packaging as an EXE, CPU/memory measurements.

Things the audio probe must settle: which Spotify process carries the sound (it tries them in order), whether the beats
feel right on your music (real songs are messier than my synthetic test), and the latency between sound and bars.


## Logo, icon and installing like a normal program

The logo (aurora ribbons) is generated by `python scripts/make_assets.py` into `aurora/assets/` (logo.png, icon.ico, tray.png,
wordmark.png). It is used for the window and taskbar icon, the tray icon, the settings header, the About section and the installer.

| Want | Do this (on Windows) |
|---|---|
| Desktop shortcut with the logo, no console window | double-click `create_shortcut.bat` |
| A real program, no Python needed | double-click `build_exe.bat` -> `dist\AURORA\AURORA.exe` |
| A Setup.exe installer | after build_exe.bat, open `installer.iss` in Inno Setup (free) and Compile |

These three scripts could not be run in the build environment (it is not Windows): the logo/icon files and the wiring are
tested, the PyInstaller build, installer and shortcut are **unverified**. If one fails, send me a screenshot of the window.
