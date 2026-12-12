# sticker-star-pc

**Paper Mario: Sticker Star** (Nintendo 3DS) running natively on **Windows**, with an optional
**Remaster** layer: a live mini map, choose-your-target battles, timed blocks, battle rewards, level-ups, boss
retry, autosave, a cheat menu, a list of what's left to find, and achievements. Built and tested with the
European version.

> **Version 1.0: bug hunters wanted!** Everything planned is in. All 40 levels were opened with a complete save
> and dozens of battles fought by automated tests without a crash, but nobody has played the whole game start to
> finish on it yet. If something breaks or looks off, please
> [open an issue](https://github.com/meandmydawgcoco-collab/sticker-star-pc/issues/new/choose). Your saves are
> backed up at every start.

> ## 🎮 BRING YOUR OWN GAME
>
> **This repo contains no game files, and it never will.** No ROMs, no CIAs, no `code.bin`,
> no generated code, no compiled game libraries, no textures.
>
> You need your **own** decrypted copy of the game, dumped from **your own** 3DS with
> [GodMode9](https://github.com/d0k3/GodMode9). Please don't ask for game files, and don't upload
> them anywhere, including issues and pull requests.

## The original game is always one setting away

**Click the left stick** while playing (or press **F2**), open the **Remaster** tab and set **Style** to
**Original game**. Every change turns off and the game plays exactly as it shipped. Mods can be
switched off there too.

## What it adds

**Exploring**
- **Live mini map**: the room's real floor plan, with Mario, enemies, ? Blocks, stickers, hidden blocks, exits and more
  as they are right now. Flick the right stick up (or press M) to show or hide it.
- **What's left to find**: Comet Pieces and HP-Up Hearts per level, counted from your own save.
- **Stuck? Back to the room's entrance**, for when Mario's caught somewhere.
- **Widescreen** that shows more of the world instead of stretching it, and a **one-screen layout**.

**Battles**
- **Choose target** with LT / RT, **Enemy HP** for each enemy, **timed block and counter** with a cue to learn the timing.
- **Run away** by mashing A, **Difficulty** (Hard / Very hard), **battle speed**, **slow motion**, **controller rumble**.
- **Boss checkpoint**: retry a boss from the moment it started.

**Rewards and stickers**
- **Bonus coins** for wins, streaks and perfect wins, **heal after battle**, **sticker drops**, optional **level-ups**.
- **Basic Jumps and Hammers come back**, so you never run dry. A **sticker randomizer** for a second run.

**Comfort**
- One tidy menu with pages, which pauses the game. **Autosave**, save **backups**, **fast text**, **game speed**,
  **skip the intro**.
- A **Journal** with Thing sticker hints for every boss and spot, all HP-Up Hearts and secret doors.
- **Cheats** (off by default): give yourself any sticker, warp to any level, infinite HP and more. It asks first.
- **16 achievements** and **statistics**, with [RecompLauncher](https://recomplauncher.com) support.
- **Mods on/off** in game: texture packs and game file mods (like the TTYD-style pack).

Full list: [docs/FEATURES.md](docs/FEATURES.md). What players asked for and why:
[docs/RESEARCH.md](docs/RESEARCH.md). What was tested and what wasn't:
[docs/TESTING.md](docs/TESTING.md).

## Play it

**With RecompLauncher:** add this repo; it asks for your game, recompiles it once, then plays.

**By hand:** download the release zip, unzip it, double-click **Play Sticker Star.exe** and pick
your decrypted game. The first time it recompiles the game for your PC (about 20 minutes).

**TTYD-style pack (optional, bring your own download):**

```powershell
powershell -ExecutionPolicy Bypass -File install-ttyd-pack.ps1 "C:\path\to\the-pack.zip"
```

**Other community mods (optional, bring your own download):** each gets its own On/Off row in the
Remaster tab. Tested with: Royal Sticker Boss Defense (HunterXuman), Skippable Dialogue, Skip Intro.

```powershell
powershell -ExecutionPolicy Bypass -File install-mod.ps1 "C:\path\to\mod.zip" boss-defense
powershell -ExecutionPolicy Bypass -File install-mod.ps1 "C:\path\to\mod.rar" skippable-dialogue
powershell -ExecutionPolicy Bypass -File install-mod.ps1 "C:\path\to\mod.zip" skip-intro
```

Modding tools that work with this game (not needed to play): [gibberish](https://github.com/LongBoost/gibberish)
(game scripts), [carcillante](https://codeberg.org/Ivylag/carcillante) (map data) and
[pm4utils](https://github.com/MasterOfRespawn/pm4utils)'s save editor. Back up your saves first: the save
editor is experimental and can soft-lock the game.

## Build it yourself

Needs Git and Rust. This downloads [fearkov/zakuro](https://github.com/fearkov/zakuro) v0.2.33,
applies `zakuro-patch/sticker-star.patch` and builds it:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\build-zakuro.ps1
```

`scripts\make-release.ps1` builds the release zip. The remaster code is in the patch:
`crates/zakuro/src/qol/` is the reusable part (options, achievements, RecompLauncher link, file
tracking, presets), `crates/zakuro/src/games/sticker_star.rs` and `star_map.rs` are everything about this game. The mini
map's icons are drawn from plain shapes by `scripts/make_map_icons.py`.

## Help test it

Play it, try odd things, and tell us what breaks. Especially useful: whole worlds played through, boss battles, long
sessions, other PCs and graphics cards, and the items under "Not tested yet" in
[docs/TESTING.md](docs/TESTING.md). Please never attach game files or save states to an issue; a description, a
screenshot and `zakuro.log` (in `%APPDATA%\zakuro`) are enough.

## Credits

Zakuro and 3dsrecomp are by fearkov (MIT, `zakuro-patch/LICENSE-zakuro.txt`). This repo is MIT.
Paper Mario: Sticker Star is © Nintendo / Intelligent Systems. Not affiliated with Nintendo.
