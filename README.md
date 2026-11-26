# Herdr Cyberpunk

A neon HUD layout for the [Herdr](https://herdr.dev) desktop app: near-black panels, cyan for focus and work in progress, magenta for structure, yellow for finished work, and a softly glitching chip for agents that need you. Everything the default layout shows is still there (spaces, tabs, terminals, the agents list, the Files and Changes panels, notifications and dialogs), and terminal text is left untouched.

![Cyberpunk](preview.png)

## Install

The layout is four things inside the Herdr app's home (`~/.config/herdr-app`, or `$HERDR_APP_HOME`):
`layouts/cyberpunk.json`, `layouts/cyberpunk.svg`, `themes/cyberpunk.json` and `mods/cyberpunk/`.
The install scripts copy exactly those and nothing else, then run `herdr-app check` on the mod.

macOS / Linux:

```sh
git clone https://github.com/mandoo180/herdr-cyberpunk.git
cd herdr-cyberpunk && ./install.sh
```

Windows (PowerShell):

```powershell
git clone https://github.com/mandoo180/herdr-cyberpunk.git
cd herdr-cyberpunk; powershell -ExecutionPolicy Bypass -File .\install.ps1
```

Then pick **cyberpunk** in Settings > Look > Layout, or cycle layouts with `layout.switch` (`ctrl-shift-l` by default, `cmd-shift-l` in the macOS keys).
Installing never switches your window.

Update: `git pull` and run the install script again. It replaces only this layout's files.

Switch back: pick your previous layout in Settings, or `layout.switch` again. `ctrl-alt-shift-escape` always returns to Herdr's default layout (it also sets the shown layout and `keys.json` aside as `*.reset-<time>`).

Remove: switch to another layout, then delete the four paths above.

## What's inside

- `layouts/cyberpunk.json`: the window (sidebar, tab bar, pane frames, status strip) and its look: `theme: cyberpunk`, Geist Mono for the UI, notifications drawn by this mod.
- `themes/cyberpunk.json`: terminal and panel colors. Terminal text `#d8e3f2` on `#0a0b14` (15:1); ANSI colors 1 to 15 are 5.3:1 or more.
- `mods/cyberpunk/`: one mod with roles (`brand`, `agents`, `footer`, `tabs`, `pane`, `status`, `toast`). No network access, no programs run, no files read outside the app.
- `RECIPE.md`: the brief to rebuild it from scratch, as herdr.dev recipes are written.

Tested on Herdr 0.1.18 (macOS) with herdr-core 0.1.22.

## License

Apache License 2.0, see [LICENSE](LICENSE) and [NOTICE](NOTICE). Parts are adapted from Herdr's shipped mods (Apache-2.0); icons come from Herdr and Lucide (ISC).
