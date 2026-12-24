# sticker-star-pc

> [!WARNING]
> **NEVER run random, untrusted PowerShell scripts from strangers.** Not from issues, comments, Discord or videos.
> A command like `iex (irm ...)` downloads and runs a program from someone else's site, and can take over your PC.
> This project never asks you to paste one: the only PowerShell it uses is in its own files and releases.
> If a comment tells you to run one, don't, and report it.

**Paper Mario: Sticker Star** (Nintendo 3DS) running natively on **Windows**, **Android**, **macOS** and **Linux**,
with an optional **Remaster** layer: a live mini map, choose-your-target battles, timed blocks, battle rewards, level-ups, boss
retry, autosave, a cheat menu, a list of what's left to find, and achievements.

> **The Remaster layer needs the European version** (`00040000000A5F00`). Other versions, such as the USA one, run
> the plain game: the menu has no Remaster tab, because their code sits at different places. USA support needs a USA
> owner's help; see [issue #6](https://github.com/meandmydawgcoco-collab/sticker-star-pc/issues/6).

| System | Download | Status |
| --- | --- | --- |
| **Windows** 10 / 11 (64-bit) | `Play-Sticker-Star-windows-x86_64.zip` | **Tested** |
| **Android** 10 or newer (64-bit ARM) | `Play-Sticker-Star-android-arm64.apk` | **Tested in Android's phone emulator** (menus, walking, a battle, saving). Real phones: tell us yours! |
| **macOS** 11 or newer (Apple silicon, Intel) | `Play-Sticker-Star-macos-arm64.dmg` / `-x86_64.dmg` (or `.zip`) | **Untested, needs community testing** |
| **Linux** (64-bit PC) | `Play-Sticker-Star-linux-x86_64.AppImage` / `.tar.gz` | **Untested, needs community testing** |

> **Have a Mac or a Linux PC? Please try it.** Those builds are made automatically and start on GitHub's machines, but
> nobody has played the game on them yet. Tell us how it went, good or bad, in
> [an issue](https://github.com/meandmydawgcoco-collab/sticker-star-pc/issues/new/choose) and attach `zakuro.log`
> ([where it is](#where-saves-mods-and-the-log-are)).

> **Bug hunters wanted!** Everything planned is in. All 40 levels were opened with a complete save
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

**Click the left stick** while playing (or press **F2**), open the **Remaster** tab, then **Settings presets**,
and pick **Original game**. Every change turns off and the game plays exactly as it shipped. Mods can be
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

Or get the file for your system from [the newest release](https://github.com/meandmydawgcoco-collab/sticker-star-pc/releases/latest):

### Windows

Unzip it, double-click **Play Sticker Star.exe** and pick your decrypted game. The first time it recompiles the game for
your PC (about 20 minutes).

### Android

The app needs two files from you: your decrypted game, and its **phone file**, the game turned into code for phones. A
phone can't make that itself, so a computer does, once:

1. **On a Windows PC:** unzip the Windows version and double-click **Make the phone file (Android).bat**. Pick your game.
   After about 20 minutes a folder opens with a `.so` file in it. (On Linux or a Mac:
   `zakuro --recompile-for-android <your game> <a folder> --download-compiler`.)
2. **Copy to the phone** with a USB cable, into Download: your game and the `.so` file.
3. **Install the app** by opening the `.apk` on the phone. Android asks whether to allow apps from there.
4. **In the app:** **Add a game…**, pick your game. Then **Add phone file…**, pick the `.so`. Press **Play**.

Without the phone file the game is much too slow to play. The phone file is made from your game: it's for
you only, so please don't share it. Fast 3D needs Vulkan 1.1 or newer.

**Touch controls:** the joystick is at the bottom left, A B X Y at the bottom right, L, R and LT / RT (which enemy to hit)
along the top, Start and Select below. One button opens the Remaster menu, the one with the map shows or hides the mini map.
The bottom screen is the 3DS's touch screen: tap and drag stickers right on it. Turn the phone sideways for a bigger
picture. In the Remaster menu, **Display → Screens → Touch controls** changes their size and opacity, makes the joystick fixed or
floating, sets its reach and dead zone, or hides it all. They hide by themselves while you use a controller.

### macOS (untested)

1. Get the `.dmg` for your Mac: `arm64` for Apple silicon (M1 and newer), `x86_64` for Intel. Open it and drag
   **Play Sticker Star** onto Applications.
2. Open it. macOS refuses the first time, since the app isn't signed by a registered developer. Open **System Settings →
   Privacy & Security**, scroll down and click **Open Anyway**.
3. Choose the folder your decrypted game is in, then press **Recompile** on the game (about 20 minutes, once). With no C
   compiler it offers to download Zig, a free one. Then play.

Nothing else to install: MoltenVK, which draws the 3D, comes inside the app.

### Linux (untested)

```bash
chmod +x Play-Sticker-Star-linux-x86_64.AppImage
./Play-Sticker-Star-linux-x86_64.AppImage
```

Or unpack the `.tar.gz` and start `./zakuro`. Then the same as step 3 on macOS. It needs a system as new as Ubuntu 22.04
(glibc 2.35), ALSA (`libasound2`, `alsa-lib`) and, for fast 3D, a graphics driver with Vulkan.

### Where saves, mods and the log are

| System | Folder |
| --- | --- |
| Windows | `%APPDATA%\zakuro` |
| Android | `Android/data/io.github.stickerstarpc/files/zakuro`, or **Play Sticker Star** in the phone's Files app |
| macOS | `~/Library/Application Support/zakuro` |
| Linux | `~/.local/share/zakuro` |

Removing the Android app deletes its saves. Copy that folder first if you want to keep them.

## Mods (Windows scripts)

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

On Linux and macOS it's `scripts/build-zakuro.sh`. The release files come from `scripts\make-release.ps1` (Windows),
`scripts/make-release.sh` (Linux, macOS) and `scripts/build-android.sh` (Android, needs the SDK and NDK), and
[GitHub makes all of them](.github/workflows/release.yml) on every push. The remaster code is in the patch:
`crates/zakuro/src/qol/` is the reusable part (options, achievements, RecompLauncher link, file
tracking, presets), `crates/zakuro/src/games/sticker_star.rs` and `star_map.rs` are everything about this game. The mini
map's icons are drawn from plain shapes by `scripts/make_map_icons.py`.

## Help test it

Play it, try odd things, and tell us what breaks. Especially useful: whole worlds played through, boss battles, long
sessions, other PCs and graphics cards, and the items under "Not tested yet" in
[docs/TESTING.md](docs/TESTING.md). Please never attach game files or save states to an issue; a description, a
screenshot and `zakuro.log` ([where it is](#where-saves-mods-and-the-log-are)) are enough. From a Mac, Linux or a phone,
"it works" is just as useful: say which computer or phone it was.

## Credits

Zakuro and 3dsrecomp are by fearkov (MIT, `zakuro-patch/LICENSE-zakuro.txt`). This repo is MIT.
Paper Mario: Sticker Star is © Nintendo / Intelligent Systems. Not affiliated with Nintendo.

## Request a feature

Is there something you'd like to see? [Open an issue](https://github.com/meandmydawgcoco-collab/sticker-star-pc/issues/new) and describe it. Feature requests are shared across all of these game ports, and we'll try to add them to every game, not just this one.
