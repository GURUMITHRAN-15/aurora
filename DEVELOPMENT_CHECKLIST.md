# AURORA development checklist (mapped to the PRD)

Legend: DONE = built and covered by automated tests · UNVERIFIED = built, not yet seen working on a real PC · TODO = not built.
Automated tests: about 720 passing (`python -m unittest discover -s tests -t .`). Qt code is only tested against a stand-in.

## Decisions that differ from the PRD (on purpose)
- **Audio scope:** PRD says "capture system playback audio". You chose **Spotify only** (per-process capture), so other apps never move the lights. Kept.
- **Spotify access:** Windows media session (SMTC) only. No Spotify Web API, so no Spotify credentials are stored anywhere.
- **Rendering:** QPainter (not QML/shaders) for now. Fine for these effects; revisit only if profiling shows a problem.
- **Name:** the project is AURORA. "VYBE" is an existing product's name, so avoid using it as ours.

## Phase 0 - inspection: DONE (this file)

## Phase 1 - foundation
- DONE: PySide6 app, settings window (header with cover + serif title, tabs Display / Lights / Lyrics / Shortcuts / General, lime accent), dark design, tray icon, validated settings saved to ~/.aurora/settings.json
- TODO: application logging to a file (right now only console prints), log file (only the hidden start writes ~/.aurora/aurora.log)
- DONE (unverified on PC): start with Windows (HKCU Run key, hidden via start_aurora.pyw)
- UNVERIFIED: the settings window look on a real PC (user reported UI problems, details not received yet)

## Phase 2 - Spotify integration
- DONE: title, artist, album, duration, playing/paused, position (extrapolated, ~8 ms drift measured), track-change detection
- DONE: previous / play-pause / next, Open Spotify button
- UNVERIFIED: playback buttons and Open Spotify on a real PC; Spotify restart recovery (code retries, not field-tested)
- UNVERIFIED: album artwork from the Windows thumbnail (code + tests with fake thumbnails; the Windows call itself has not run)

## Phase 3 - lyrics
- DONE: LRCLIB search with strict matching, line + word-level LRC, sync, fade-in, loading / unavailable / instrumental / error states, local cache
- TODO: manual lyric search, smooth scrolling, extra animations (scale, letter spacing, gradient text), text appearance settings, other lyric sources
- Known limit: many regional songs only have plain (unsynced) lyrics on LRCLIB; we show that honestly instead of faking timing

## Phase 4 - audio engine
- DONE and confirmed on your PC: Spotify-only capture, bass/mid/treble, beat detection, 24-bar spectrum
- TODO: sensitivity control (brightness exists; sensitivity does not), audio-device-change testing

## Phase 5 - ambient lighting
- DONE: 8 styles (Glow line, Aurora, Edge glow, Horizon, Pulse, Running lights, Spectrum, Border runner), beat pulse, treble colour shift, fade on pause, all monitors
- DONE (unverified on PC): album-art colours (cover -> dominant colours -> lights), generated palette as fallback
- TODO: per-monitor light settings

## Phase 5b - VYBE-style feature set (new, all UNVERIFIED on a real PC)
- DONE in code + stand-in tests: colour modes (album / 8 presets / custom 4 / rainbow), beat sync (sound / tap tempo / off)
- DONE: 14 subtitle styles + 4 word highlights (word position inside a line is an ESTIMATE without word-timed lyrics)
- DONE: 8 background arts incl. Mosaic with sliders, Open as window/full screen, lyrics position, subtitles on/off
- NOT built: system-wide hotkeys, drag-to-move lyrics, styles in the small floating lyrics window, CPU/FPS measurement

## Phase 6 - immersive experience
- DONE: floating lyrics window (click-through option), window keys (timing, Space/N/P)
- DONE (unverified on PC): Display mode (full screen, lights behind, choose screen), 4 layouts, on-screen controls, keys
- DONE (unverified): crossfade between layouts and light styles, fade-in on open
- TODO: global shortcuts

## Phase 7 - release
- DONE: logo + icon + wordmark (generated), used in windows / tray / header / About; version 1.0.0
- UNVERIFIED (written, not run - needs Windows): build_exe.bat (PyInstaller), installer.iss (Inno Setup), create_shortcut.bat
- TODO: long-session / memory test, CPU measurement on your PC

## PRD acceptance scenarios
1 Spotify detected: confirmed · 2 song change updates metadata: confirmed, artwork unverified on PC · 3-4 synced lyrics + timing: confirmed ·
5 missing lyrics fallback: confirmed · 6-7 lights follow intensity/bass: confirmed (probe), new styles unverified ·
8 pause fades effects: confirmed · 9 resume resyncs: unverified · 10 Spotify restart: unverified · 11 device change: unverified ·
12 settings persist: tested in code, unverified on PC · 13 long sessions: not tested

## Recommended order
1. Fix whatever the first real run shows (settings window, display mode, album colours, playback buttons)
2. Logging, sensitivity, manual lyric search
3. Packaging + CPU/memory measurements
