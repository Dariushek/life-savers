# life-savers

Scripts that make everyday tasks on Linux easier.

## Install

```sh
git clone https://github.com/Dariushek/life-savers.git
cd life-savers
./install                  # pick from a menu
./install ytmp4s plsubs    # or by name
```

Links the scripts into `~/.local/bin` and asks for the settings of this machine, saved in `~/.config/<name>/config`. Keep the clone, the links point into it. `git pull` updates the scripts.

`./install --reconfigure <name>` asks for the settings again.

## Scripts

| Script | Does | Usage | Needs |
|--------|------|-------|-------|
| `fix-resolution-on-wake.sh` | Sets the monitor back to its resolution and refresh rate, also at login | `fix-resolution-on-wake.sh` | KDE Plasma, `kscreen-doctor` |
| `plsubs` | Downloads Polish subtitles and syncs them to the video | `plsubs [-f] [file-or-dir ...]` | `ffmpeg`, `python` |
| `watch-screenlock.sh` | Runs `fix-resolution-on-wake.sh` after each screen unlock, starts at login | `watch-screenlock.sh` | `fix-resolution-on-wake.sh`, `dbus-monitor` |
| `ytmp3` | Downloads the audio of videos as mp3 | `ytmp3 <url ...> [yt-dlp options]` | `yt-dlp`, `ffmpeg`, a browser |
| `ytmp4` | Downloads videos as mp4 | `ytmp4 <url ...> [yt-dlp options]` | `yt-dlp`, `ffmpeg`, a browser |
| `ytmp4s` | Downloads videos from a file of links as mp4, keeps only the failed links in it | `ytmp4s [links_file] [output_dir] [--descriptions]` | `yt-dlp`, `ffmpeg`, a browser |
