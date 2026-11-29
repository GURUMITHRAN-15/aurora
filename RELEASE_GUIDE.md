# AURORA - step-by-step guide to finish and publish

Follow the parts in order. Each step says what to do, what you should see, and what to send me if it does not work.
Do not skip Part 1: almost everything has only been tested against a stand-in for Windows, never on a real PC.

---------------------------------------------------------------------------------------------------
## Part 1 - Run it on your PC (30 minutes)

1. Install Python 3.11 or 3.12 from python.org. On the first installer screen **tick "Add python.exe to PATH"**.
2. Unzip `aurora.zip` to a folder with a short path, for example `C:\AURORA`.
3. Make sure the **Spotify desktop app** (not the web player) is open and a song is playing.
4. Double-click `run_aurora.bat`. The first run installs packages (a few minutes). Later runs start fast.
   - Expect: the AURORA settings window with the logo, the song name, cover art and chips ("Playing", "Synced lyrics ready").
   - If you see red error text, take a screenshot of the black window and send it to me.

## Part 2 - Test everything (use this checklist, tick as you go)

| # | Test | Expected | Result |
|---|---|---|---|
| 1 | Header | cover, title in serif font, "artist - album", chips | |
| 2 | Prev / Play-Pause / Next buttons | Spotify obeys | |
| 3 | Open Spotify button (close Spotify first) | Spotify starts | |
| 4 | Lights tab: click each of 8 styles | edge lights change, no flicker | |
| 5 | Colours: Album art, each Preset, Custom (pick colours), Rainbow | colours change smoothly | |
| 6 | Beat sync: Listen to sound / Tap tempo (tap along) / Off | pulses follow the choice | |
| 7 | Brightness and Smoothness sliders | live change | |
| 8 | Display tab: Start display mode | full screen, lights behind, lyrics in front | |
| 9 | Display keys: Esc, Space, N, P, L, 1-4, T, Left/Right | each works | |
| 10 | Open as Window, Open on (2nd screen if you have one) | opens where chosen | |
| 11 | All 4 layouts | each looks right, no text off-screen | |
| 12 | Each of 8 background arts | animates, follows the music | |
| 13 | Mosaic sliders and tile size | change live | |
| 14 | Lyrics tab: each subtitle style, Plain, Calm, each Highlight | readable, no ugly jumps | |
| 15 | Lyrics position Centered / Lower / Upper | text moves | |
| 16 | Pause a song | lights fade out, lyrics dim | |
| 17 | Resume | lyrics re-sync | |
| 18 | Close Spotify, reopen | AURORA recovers by itself | |
| 19 | Switch headphones / speakers while playing | lights keep working (or recover in a few seconds) | |
| 20 | Close settings window | goes to tray, notice shown; tray menu works | |
| 21 | General: Start with Windows on, reboot | AURORA starts hidden in the tray | |
| 22 | Leave it playing 1 hour; open Task Manager | CPU low (single digits %), memory not growing | |

For anything that fails: screenshot + what you did + (if any) the black console text. Send it to me and I fix it, then repeat Part 1.
Songs with only "Lyrics not synced" are normal: LRCLIB has no timed lyrics for them.

## Part 3 - Polish decisions (10 minutes)

- Pick the default look you want new users to see (style, colours, background, lyric style). Set them in the app, then
  copy `C:\Users\<you>\.aurora\settings.json` aside; it shows the values to use as defaults.
- Decide the final name. Search Google, GitHub and the Microsoft Store for "AURORA lyrics" and "AURORA lights". If a music or
  lighting product already uses it, rename (tell me the new name and I change it everywhere).

## Part 4 - Build the program (.exe)

1. Double-click `build_exe.bat` (needs internet for PyInstaller; takes a few minutes).
2. Result: `dist\AURORA\AURORA.exe`. Double-click it.
   - Expect: same app, no black console window, logo in the taskbar.
   - Most likely failure: it opens then closes, or says a module is missing. Look in `C:\Users\<you>\.aurora\aurora.log`
     and send me that file; the fix is usually adding one `--hidden-import` line to `build_exe.bat`.
3. Run through Part 2 tests 1, 2, 4, 8, 16 using the .exe, not the Python version.

## Part 5 - Make the installer

1. Install **Inno Setup** (free, jrsoftware.org).
2. Open `installer.iss` in Inno Setup, press **Compile** (the green play button).
3. Result: `installer\AURORA-Setup-1.0.0.exe`.
4. Install it on a **different PC or a new Windows user account** (this proves nothing from your dev setup is needed).
   Check: Start-menu entry, desktop icon, app starts, uninstall works from Settings > Apps.
5. Expect a blue "Windows protected your PC" box. That is SmartScreen for unsigned apps: click **More info > Run anyway**.
   (A code-signing certificate removes it but costs money; skip it for a free project and explain it in the README.)

## Part 6 - Put it on GitHub

Easiest way (no commands): install **GitHub Desktop**.
1. Create a free account at github.com.
2. GitHub Desktop > File > Add local repository > choose your AURORA folder > "create a repository" when asked.
3. Commit all files with the message "AURORA 1.0.0". The included `.gitignore` keeps build files out.
4. Publish repository: name it `aurora`, keep **Public** ticked.

Command-line way (same result), in a terminal inside the folder:
```
git init
git add .
git commit -m "AURORA 1.0.0"
git branch -M main
git remote add origin https://github.com/<your-name>/aurora.git
git push -u origin main
```

## Part 7 - Make the page look professional

1. Take 4-6 screenshots (Windows key + Shift + S): settings window, display mode with lyrics, a background art, lights.
   Put them in a folder `docs/` and show them near the top of README.md like `![](docs/display.png)`.
   Optional: record a 10-second screen clip and attach it to the README as a GIF.
2. In README.md add at the top: what it is, "Windows 10/11 + Spotify desktop app", the download link (Part 8), and the
   privacy sentence (audio from Spotify only, processed on your PC, never stored or uploaded; lyrics requests go to lrclib.net).
3. Repository "About" box: one-line description and topics: `spotify`, `lyrics`, `windows`, `pyside6`, `ambient-lighting`.

## Part 7b - The download website (already built, in the `docs/` folder)

1. Open `docs/config.js` and change `YOUR-GITHUB-NAME` to your GitHub user name (and `repo` if you named it differently).
2. Optional: add screenshots to `docs/screens/` and list them in `config.js` (the section stays hidden if the list is empty).
3. Push to GitHub (Part 6). Then on GitHub: repo > **Settings** > **Pages** > Source: **Deploy from a branch**, Branch: `main`, folder: `/docs` > Save.
4. After about a minute the site is live at `https://<your-name>.github.io/aurora/`. Put that link in the repo's "About" box.
5. The Download button finds your newest release by itself: it links to the file named `...Setup...exe` in your latest Release, or to the Releases page if none is found. Publish the Release (Part 8) before sharing the site.
6. Own domain (optional): buy one, then Pages > Custom domain. Cloudflare Pages or Netlify also work: point them at the `docs` folder.
7. Test: open the site on your phone and on a PC, click Download, and read the privacy page once.

## Part 8 - Publish the release

1. On GitHub: your repo > **Releases** > **Draft a new release**.
2. Tag `v1.0.0` (call it **beta** in the title until real users have tested it).
3. Drag in `AURORA-Setup-1.0.0.exe` (and optionally a zip of `dist\AURORA`).
4. Paste release notes: features, "Windows only", the SmartScreen note, known limits (below), and how to report problems.
5. Publish. The release page link is what you share (friends, Reddit communities for Spotify/Windows customisation, etc.).

## Part 9 - Legal and honesty checklist (tick all before sharing widely)

- [ ] `LICENSE` is in the repo (MIT provided; change it if you prefer something else).
- [ ] `THIRD_PARTY.md`: confirm each package licence on its PyPI page, especially **proc-tap**. Fix the table if different.
- [ ] README says clearly: unofficial, not affiliated with Spotify; no lyrics are bundled (fetched from lrclib.net at runtime and cached locally).
- [ ] README states exactly what is sent to lrclib.net: song title, artist, album, duration, your IP address and the name `AURORA/0.1 (personal learning project)`.
- [ ] No telemetry, no accounts - keep it that way, and say so.
- [ ] Name and logo checked (Part 3). The logo is original; do not add anyone else's artwork.
- [ ] You are not charging money while using Spotify's name or a third party's lyrics; keep it free/open-source.

## Part 10 - Known limits to list in the release notes

- Windows 10/11 only; Spotify desktop app only (not web player, not other players).
- Lyrics exist only when LRCLIB has timed lyrics for that song. Highlighted word inside a line is an estimate unless the lyrics file has word timing.
- No system-wide hotkeys yet; subtitle styles and background art appear in display mode, not in the small floating lyrics window.
- Unsigned installer shows a SmartScreen warning.

## Part 11 - After release

- **Bug reports:** ask people to open a GitHub Issue with a screenshot and `%USERPROFILE%\.aurora\aurora.log`.
- **New version:** change `__version__` in `aurora/__init__.py` and the two `1.0.0` lines in `installer.iss`, rebuild (Parts 4-5),
  make a new Release (`v1.0.1`). Run `python -m unittest discover -s tests -t .` first; all tests must pass.
- **Ideas for later:** system-wide hotkeys, styles in the floating lyrics window, per-monitor lights, manual lyric search,
  a sensitivity slider, code signing if the project grows.

## Quick troubleshooting

| Problem | Try |
|---|---|
| "python is not recognised" | reinstall Python with "Add to PATH" ticked, reopen the window |
| Lights do nothing | play a song in the Spotify **desktop** app; check Lights tab is on; send the status chip text |
| No lyrics | chip says "Lyrics not synced" / "No lyrics found" = LRCLIB has none for that song |
| Stutter / high CPU | Lights tab: lower Smoothness to 30; try Plain lyrics; set background to None; tell me which style |
| .exe closes at once | send `.aurora\aurora.log` |
