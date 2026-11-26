# Cyberpunk

A neon HUD restyle of Herdr's default window for all-day use: near-black panels with faint scanlines in the sidebar, cyan for focus and work in progress, magenta for structure, yellow for finished work, and a hot pink-red, softly glitching chip for agents that need you. Spaces, tabs, terminals, the agents list, notifications and dialogs all stay where Herdr (main) has them; terminal text is untouched by any effect.

![Cyberpunk](preview.png)

## What you see

Left to right, top to bottom (sizes at zoom 1):

- **Sidebar**, 272 px wide (folds to a 76 px rail on macOS, 44 px elsewhere). Background `#090a13` at 90 % over a scanline texture (white 2 px lines every 6 px at 28 % in a 540x2400 PNG, drawn `cover`), so lines read at about 3 %.
  - **Brand**, 52 px: room for the macOS window buttons (80 px), then `HERDR` 16 px bold `#e2eaf7` with a cyan (`#00e5ff`, 73 %) ghost 1.5 px left and a magenta (`#ff2bd6`, 73 %) ghost 1.5 px right, `//NET` 10 px bold magenta, and below it `SYS.ONLINE` 9 px `#7a84ad` with a 5x8 cyan block that fades between 25 % and 100 % every 2.4 s. Right: search (opens the picker) and fold-sidebar buttons, 26 px, hover cyan.
  - **Spaces**: Herdr's own `spaces` list, in the theme's colors.
  - **Agents**: header `// AGENTS` 10.5 px `#7a84ad`, a 1 px `#3b3470` rule, counters `1!!` (`#ff2a6d`), `1RUN` (cyan), `1DONE` (`#f8e71c`), and the sort button (clock or layers icon). Sections in priority order: `NEEDS YOU`, `DONE`, `WORKING`, `IDLE`, each in its status color with a count. Rows 30 px: a 2 px left bar in the status color, the program icon, the space name and `· detail`, the age (`3m`), and a status chip. Sub-agents hang under their parent with tree lines.
  - **Footer**, 69 px: `SETTINGS` and `ADD MACHINE` rows, 11.5 px semibold, hover cyan; a cyan square on Settings when an update is ready.
- **Tab bar**, 42 px, `#090a13`, 1 px `#262447` bottom border. Tabs are flat cells: `01`, `02` … (10.5 px bold, cyan on the shown tab), program icon, name, a spinner or a 6 px status square, and on the shown tab a close x. The shown tab has `#171a33` fill and a 2 px cyan top rule. Then a 26 px `+` box (hover cyan). Right: `FILES` and `CHANGES`, 11 px semibold, the open one underlined 2 px magenta.
  Where the system draws no window buttons (Linux, Windows), the bar ends with a 1x18 px `border` divider and minimize, maximize (restore when maximized) and close as Herdr's 16 px vector glyphs in 34x28 cells; close turns `#ff2a6d` with white on hover.
- **Panes**, 8 px padding and gaps on `#05060b`. Each pane is a card: `#0a0b14`, 1 px `#262447` border, 2 px radius; the focused pane's border is cyan. Each has a 26 px header: an ID tag (program icon + upper-case name, bold 11.5 px) on a block that ends in a 12 px slant; on the focused pane the tag is cyan with dark text followed by a 3 px magenta bar and a magenta slant, otherwise `#171a33` with `#9ba7c9` text. Then `[t12]` (dim), the folder (`~/…`), the branch in magenta with a branch icon, and on the right the status chip. Hovering the header shows split right, split down, zoom and close.
- **Status strip**, 26 px: a 3x12 magenta bar, `NET://THIS-MAC` (or the space's machine), the branch in magenta, `RUN n` cyan, `!! n` red, `DONE n` yellow, `IDLE n` dim (each dim when 0); right: the palette key (`⌘⇧P COMMANDS`), `LAYOUT CYBERPUNK`, and the time `HH:MM`.
- **Notifications** (bottom right, Herdr's toast frame): `popover` fill, a 3 px bar on the left in the level color, a 9.5 px bold label with a trailing 1 px rule at 27 % (`// ALERT` red for errors, `// DONE` yellow for success and for Herdr's "… finished" info notices, `// WARN` cyan, `// SIGNAL` cyan for other info), the title 13 px semibold, the body 11.5 px muted. Errors also carry the `NEEDS YOU` glitch chip on the right. A "needs login" notice shows the `hc machine login <name>` command in cyan with a `COPY` / `COPIED` button.
- **Type**: UI in Geist Mono (ships with Herdr). Terminals keep the person's font (Herdr's JetBrains Mono 14 when unset) and padding 14x12.
- **Theme** `cyberpunk`: terminal `#0a0b14` / `#d8e3f2` (15:1), cursor magenta, selection `#3b1856`; ANSI `#3b3f63 #ff4d7a #3cf5a0 #f8e71c #4d9bff #ff4fdc #14e6ff #c9d4e8 / #7a84ad #ff7a9c #8affc5 #fff36b #8cbcff #ff8ae8 #7af2ff #f4f7ff` (1 to 15 are 5.3:1 or more on the terminal background). Panel colors: canvas `#05060b`, chrome `#090a13`, surface `#0e1020`, popover `#10122a`, raised `#171a33`, hover `#1b1e3d`, selected `#251238`, border `#262447`, input `#3b3470`, foreground `#e2eaf7`, muted `#9ba7c9`, dim `#7a84ad`, accent `#00e5ff`, solid `#ff2bd6`, working cyan, blocked `#ff2a6d`, done `#f8e71c`, idle dim.

## How it behaves

- **working**: a cyan ring spinner (`spin(900)`) in the agents row, the tab and the pane header, plus a `RUN` outline tag in the header.
- **blocked**: the row gets a red bar and a faint red wash; the chip reads `NEEDS YOU` (pane header, grouped view) or `!!` (priority view) in `#ff2a6d` on a 12 % red box, with cyan and magenta ghosts 1 px either side. Every 3.6 s the word glitches for about 0.3 s (`frames`, 100 ms per frame: 36 clean frames, then 3 noisy ones). Nothing else moves.
- **done**: yellow bar and a filled yellow `DONE` tag (`■` in priority view); it turns idle once the person looks.
- **idle**: no bar; a dim `IDLE` outline tag, or a 7 px hollow square in compact places.
- Notifications: Herdr posts one when an agent needs you or finishes while you aren't looking (and for its own notices); clicking runs its action (going to that agent) and dismisses it.
- Clicks: an agent row focuses its pane; a sub-agent row focuses or peeks it; the program icon of a parent folds its sub-agents; hovering a row shows pin/unpin; section headers fold. Tabs: click selects, drag onto another tab moves it, double-click renames, right-click opens Herdr's tab menu, the wheel steps through tabs. `+` opens Herdr's new menu. FILES / CHANGES toggle the side panel, remembered per space. Status strip: the palette hint opens the palette.
- The rail: below 160 px the agents list shows numbered rows (`01`, `02` …) with status bars and markers and a `»` to unfold; the footer shows icons only.
- Keys: unchanged (the person's `keys.json`); the mod sets the agent navigation order, so `agent.next/prev/select` follow the list.
- Motion is native only: spinners, the 2.4 s SYS.ONLINE fade, the blocked glitch. The clock is a 20 s data timer that skips while the window is hidden.

## Built from

- `layouts/cyberpunk.json`: root `row` (`titlebar: none`, `traffic_lights: [14, 20]`, `theme: cyberpunk`, `ui_font: Geist Mono`, `colors.chrome: #090a13e6`, `background: canvas`, `terminal_padding: [14, 12]`, `preview: layouts/cyberpunk.svg`, `toast: cyberpunk`, 1 px `border` divider). Same node ids as Herdr (main), so shipped mods that look them up keep working: `sidebar` (column, 272 px, min 44, max 480, not resizable, background image `mods/cyberpunk/art/scanlines.png` `cover`) holding `brand` (52 px, `window_drag`), `sidebar-lists` (`spaces` = shipped `spaces`, `agents`, weight 1 each, min 90) and `sidebar-footer` (69 px); `work` (column, not resizable) holding `tabs` (42 px, `window_drag`), `work-body` (row, padding 8, gap 8: `main` = `{ "tab": "active" }` with pane frame gap 8, radius 2, background `background`, lone, border 1 `border`, focus 1 `accent`, header 26 px top always; and the hidden `panel` column with the `panel-body` stack of shipped `files` and `changes`) and `status` (26 px).
- `mods/cyberpunk/` (one mod, `place: none`), roles by `props.role`: `brand`, `agents` (sort popup: `{ role: "agents", sortMenu: true }` opened as `mod: "cyberpunk"`), `footer`, `tabs`, `pane` (pane header; gets `{ pane, terminal }` from the app too), `status`, `toast` (Herdr opens the layout's toast mod with `{ title, body, level, icon, action, timeout, overlay }` and no `role`, so `main.js` treats a copy with no role and a `title` or `level` plus `overlay` as the toast). `kit.js` holds the shared pieces: `neon()` (theme colors under neon names: solid = magenta, accent = cyan, done = yellow, blocked = red), `wedge()` (a slanted edge drawn with `window.paint_path` and `PathBuilder.add_polygon`), `glitchChip()`, `tag()`, `spinner()`, `programIcon()`. The agents and tabs roles are ports of the shipped `agents` and `tabs` mods with the same commands and shared keys (`agents.sort`, `sidebar.width`, `sidebar.collapsed`, `workspace.panels`).
- Shipped mods used as they are: `spaces`, `new-menu`, `menu`, `picker`, `files`, `changes`, `machine-add`, the dialogs.
- `herdr` functions: `agents`, `terminals`, `panes`, `spaces`, `focused`, `layout`, `keys`, `shared`, `setShared`, `setAgentOrder`, `run`, `openOverlay`, `closeOverlay`, `props`, `window`, `updates`, `home`, `theme`. Commands: `pane.focus`, `pane.split`, `pane.zoom`, `pane.close`, `terminal.peek`, `terminal.pin`, `tab.select`, `tab.move`, `tab.rename`, `tab.close`, `tab.next`, `tab.prev`, `layout.show`, `layout.hide`, `layout.select`, `layout.resize`, `mod.open`, `app.settings`, `app.palette`, `window.*` (Linux and Windows buttons). No programs, no network, no files outside the mod.
- Install: `install.sh` / `install.ps1` copy the four paths into the app home (mod first, layout last) and run `herdr-app check`; they never switch the window.
- Art: `art/scanlines.png` (generated: transparent 540x2400, white 2 px lines every 6 px at alpha 72); `icons/` (copies of Herdr's shipped icons: Lucide glyphs from `workspace-chrome` and `pane`, the spinner, and the `win-*` window glyphs from `tabs`); `layouts/cyberpunk.svg` (a 320x200 drawing of the window for Settings).

## Watch out

- Scanlines only show through mods that paint `chrome`: the sidebar node holds the texture and `chrome` is 90 % opaque in this layout. Herdr's `spaces` mod paints `chrome`, so the effect covers the whole sidebar without cloning it. An opaque `chrome` hides the texture.
- Herdr's own `agents` and `tabs` keep their state in their own `localStorage`; these roles start fresh (agent ages count from the first time this layout sees them).
- `herdr-app check` renders the mod without props, so it only proves the module loads; each role must be seen in a running window.
- Settings loads the SVG preview a moment after it opens; a blank card right away is normal.
- Korean in terminals is drawn two cells per syllable with visible gaps; that is the terminal renderer and is the same in Herdr (main).
- The toast's frame (rounded corners, border, shadow) is Herdr's; the mod draws only the inside, so the left bar is clipped by the frame's corners.
- Herdr sends its "An agent finished" notice as `info`; the toast shows it in the done color by matching "finished" in the title. Herdr doesn't post a notice for an agent in the pane you're looking at.
- A theme pick in Settings replaces `cyberpunk` for this layout; the mod keeps working with any theme (it uses theme names), but the neon names then map to that theme's `solid`, `accent` and `done`.

## Done when

- `herdr-app check ~/.config/herdr-app/mods/cyberpunk` prints `check passed`.
- After `layout.switch {name: "cyberpunk"}`, `herdr-app status` shows `"layout": "cyberpunk"` and `"errors": []`, and there is no `*.error` file.
- `herdr-app shot` shows: the HERDR//NET brand with its two ghosts, the `// AGENTS` list with `NEEDS YOU`, `DONE`, `WORKING` (with a sub-agent under it) and `IDLE` sections, numbered tabs with a cyan rule on the shown one, pane headers with the slanted ID tag (cyan on the focused pane), the blocked chip in a blocked pane's header, and the status strip with RUN / !! / DONE / IDLE counts and the clock.
- An agent turning blocked in a space you aren't looking at posts a toast with a red bar, `// ALERT` and the `NEEDS YOU` chip; one finishing there posts a yellow `// DONE` toast.
- Folding the sidebar shows the numbered rail; FILES / CHANGES open the side panel; Settings › Look shows the cyberpunk card with its picture and the `cyberpunk` theme.
