# sticker-star-pc

**Paper Mario: Sticker Star** (Nintendo 3DS) running natively on **Windows**, with an optional
**Remaster** layer: battle rewards, level-ups, boss retry, autosave, fast text, a cheat menu and
achievements. Built and tested with the European version.

> **Beta.** It plays, but not every feature has been tried by hand yet, and one crash in battle
> hasn't been tracked down. Back up your saves (the Remaster does it for you) and report problems
> in the issues.

> ## 🎮 BRING YOUR OWN GAME
>
> **This repo contains no game files, and it never will.** No ROMs, no CIAs, no `code.bin`,
> no generated code, no compiled game libraries, no textures.
>
> You need your **own** decrypted copy of the game, dumped from **your own** 3DS with
> [GodMode9](https://github.com/d0k3/GodMode9). Please don't ask for game files, and don't upload
> them anywhere, including issues and pull requests.

## The original game is always one setting away

Hold **X** while playing (or press **F2**), open the **Remaster** tab and set **Style** to
**Original game**. Every change turns off and the game plays exactly as it shipped. Mods can be
switched off there too.

## What it adds

- **Battle rewards**: bonus coins for each win, more for win streaks, perfect wins and bosses.
- **Heal after battle** and optional **level-ups** (more max HP as you win).
- **Boss checkpoint**: retry a boss from the moment it started.
- **Skip the intro**: start a new game in the fixed Decalburg with 15 starter stickers.
- **Timed block and counter**: tap A as a hit lands to block it ("Blocked!"), or hit back ("Countered!").
- **Sticker drops** after wins, and **Jump & Hammer never run out**.
- **Widescreen** that shows more of the world instead of stretching it, and a **one-screen layout** with the album as a panel in battle.
- **Give back Jumps & Hammers after battle**, **Difficulty** (Hard / Very hard), **battle slow motion** and **controller rumble**.
- A **Journal** with Thing sticker hints for every boss and spot, all HP-Up Hearts and secret doors.
- **Battle speed**, **game speed** and **fast text**.
- **Autosave** save states and automatic **backups** of your save files.
- **Cheat menu** (off by default; pauses achievements while on).
- **16 achievements** and a **statistics** page, with [RecompLauncher](https://recomplauncher.com) support.
- **Mods on/off**: a texture pack and game file mods (like the TTYD-style pack) can be toggled in game.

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
tracking, presets), `crates/zakuro/src/games/sticker_star.rs` is everything about this game.

## Credits

Zakuro and 3dsrecomp are by fearkov (MIT, `zakuro-patch/LICENSE-zakuro.txt`). This repo is MIT.
Paper Mario: Sticker Star is © Nintendo / Intelligent Systems. Not affiliated with Nintendo.
