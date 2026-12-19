# Testing report

**Windows: tested. Android: tested in Android's emulator, not on a real phone yet. macOS and Linux: untested, they need
you.**

Tested on Windows 11 with the European game (00040000000A5F00), mostly headless (Zakuro running
without a window, driven by scripts, with screenshots and memory reads checked after). **Only what
is marked PASS was actually seen working.** Things that were only written, or only tested with a
simulated battle, say so.

## Thin music (#8) and brightness (#7)

| What | How it was checked | Result |
| --- | --- | --- |
| Why the music sounds thin | The emulated sound chip logged every filter the game puts on its sounds. From the title screen into World 1 and in Decalburg, the game puts a high-pass filter on the area's music (the two voices of the music stream): about -19 dB at 100 Hz, -7 dB at 200 Hz, nothing above 500 Hz. The title music gets a nearly flat filter instead. The game never asked whether headphones were in (no headphone call to the sound chip, and setting the system's headset flag changed nothing) | Found |
| Speaker bass cut Off (the default) | The same cold start to World 1, recorded twice. Title music: identical. World 1 music under 150 Hz: -43 dB with the cut, -23 dB without (about 20 dB more bass), nothing clipped | PASS |
| Brightness and Gamma | Display tab rows changed by scripted presses, saved in `sticker-star-settings.toml`. The real window captured at 100%, Gamma 1.6 and 140%: the top screen's average brightness 150, 178 and 196 of 255, the menus and mini map unchanged. Vulkan and OpenGL show the same | PASS |
| Unit tests | `cargo test --release -p zakuro` and `-p zakuro-core` (two new ones for the bass cut) | PASS, 101 of 101 and 154 of 154 |

Not checked: a real 3DS with headphones (why headphones bring the bass back there wasn't found), 3D (anaglyph and
interlaced) with Brightness and Gamma changed, Android and macOS.

## Version 1.1: Android, macOS and Linux

| System | Status |
| --- | --- |
| **Windows** | **Tested** |
| **Android** | **Tested** in Android's emulator (Android 15, the x86-64 build of the same app). Nobody has reported a real phone yet |
| **macOS** (arm64 and x86_64) | **Untested, needs community testing.** Built by GitHub, and starts there |
| **Linux** (x86_64) | **Untested, needs community testing.** Built by GitHub, and starts there |

**Have a Mac or a Linux PC? Please play it and open an issue**, with what computer it is, what worked, what didn't, and
`zakuro.log` (macOS: `~/Library/Application Support/zakuro`, Linux: `~/.local/share/zakuro`). Never attach game files or
save states.

| What, on Android | How it was checked | Result |
| --- | --- | --- |
| Adding the game and its phone file | Both picked with the phone's own file picker, copied in and recognised | PASS |
| Speed | 60 pictures a second at the title, about 45 to 60 in the menus and a level, at 2x resolution with the mini map on. The emulator shares a PC, a phone will differ | PASS |
| Joystick and buttons | Walked World 1 with the joystick; A, X, Start, mini map and menu buttons pressed | PASS |
| The bottom screen by finger | The save file picked, the album opened, stickers tapped, "All set?" answered | PASS |
| A whole battle by touch | Walked into two Goombas, picked Jump, pressed A in time, took a hit, won: coins, healing, the Jumps given back, an achievement | PASS |
| The Remaster menu by finger | Tabs, pages, scrolling, changing values, the Back key, a save state | PASS |
| Upright and sideways | Turned while playing: it goes on, and the buttons move | PASS |
| Leaving and coming back | Home, then the app again: the game waits and goes on | PASS |
| Phones without newer Vulkan | Run with only Vulkan 1.1 and without the extensions it would rather have | PASS (on a PC's graphics card) |

| What, elsewhere | How it was checked | Result |
| --- | --- | --- |
| Faster 3D | The game reuses one piece of memory for both screens, which made the 3D wait for copies four or five times a picture. No more: about twice as fast in headless runs. Pictures compared with and without it over battles, Paperize, levels and menus: the same | PASS |
| The phone file | Made on a PC from the real game with Android's own compiler: that's the one played in the emulator. Players get Zig: GitHub makes a made-up game's file with it on every build, and a small library made with it loaded and worked in the emulator. The real game's made with Zig hasn't been played yet | PASS (Android's compiler), partly (Zig) |
| Unit tests | `cargo test --release -p zakuro` on Windows | PASS, 100 of 100 |

## Version 1.0

Run with a save that has everything in it, warped from level to level.

| What | How it was checked | Result |
| --- | --- | --- |
| Every level opens | All 40 levels and towns warped into from the title screen and walked into, then 150 different rooms entered through their doors | PASS, no crash |
| Battles all over the game | Mario put on one enemy of each kind in the levels' rooms, with Choose target, Enemy HP, timed block, block cue, slow motion and Very hard on together: 83 battles against 31 kinds of enemies | PASS, no crash |
| Finding the enemies | The remaster used to search 32 MB of memory for who's fighting (54 to 72 ms each time, felt as a stutter) and missed most enemies past Goombas, so Difficulty and counters did nothing to them. It now reads the game's own table of fighters. Compared in every battle above: the same wherever the old search found them, and it finds all the others (Koopas, Spinies, Pokeys, flying ones...) | FIXED, PASS |
| Difficulty applied once | The short gap between a battle's opening tune and its music counted as a second battle, so Hard and Very hard were applied twice (a 5 HP Goomba got 20). Now 10, and the game's own HP total agrees | FIXED, PASS |
| What's left to find | With the complete save: 41 of 41 Comet Pieces, 13 of 13 hearts | PASS |
| Giving stickers | Asked first every time; "no" gives nothing, "yes" with 3 gives 3, sets give what they say | PASS |
| Level names in Warp | Compared with the names the game's own map shows; 10 of them in Worlds 3 and 4 were numbered wrong | FIXED, PASS |
| Back to the room's entrance | Walked through a door, on, and back: he lands inside the door, not on it (the first version put him on the door, which took him out again) | PASS |
| The new menu | Every page opened through scripts and looked at as pictures; pages, going back, questions and held directions have unit tests Then in the real window with key presses: a sticker given after the question, the game waiting behind the menu, a held Enter not answering by itself | PASS |
| Enemy HP | In the real window, in a battle: under the name tag, both Goombas right | PASS |
| Mini map | Compared in every room above; enemies leave it when beaten, used ? Blocks too | PASS (dragging and the right stick not tried in the window) |
| Time the remaster takes | Measured over 1800 frames: about 0.15 ms a frame exploring with the mini map on, 0.05 ms in battle (a frame is 16.7 ms). The map itself draws in 0.03 ms | PASS |
| Unit tests | `cargo test --release -p zakuro` | PASS, 94 of 94 |

## Passed in earlier versions

| What | How it was checked | Result |
| --- | --- | --- |
| Recompile and boot | Title screen, opening, into Decalburg free roam by frame 12000 | PASS |
| Clean build from the patch | Plain Zakuro v0.2.33 + `sticker-star.patch`, built from scratch | PASS |
| Unit tests | `cargo test --release -p zakuro` | PASS, 79 of 79 |
| A real battle | Walked into a Goomba in World 1-1 and fought it with Hammer stickers | PASS |
| Heal after battle (real) | 13 → 18 HP after the win and it stayed (the earlier version was undone by the game) | PASS |
| Sticker drops (real) | "Got a Shiny Jump sticker": in the save and on the album page after sorting | PASS |
| Timed block (real) | A at the right moment: 0 damage. Too early: normal damage. Block + counter: the Goomba lost 2 HP. Off: the game's own guard as before | PASS |
| Blocked! / Countered! pictures | Seen popping up and fading in a test window | PASS |
| Give back Jumps & Hammers (real) | Two Hammers used in a battle came back after it | PASS |
| Difficulty (real) | Goombas 5 → 8 HP (Hard) / 10 (Very hard); hits 2 → 3 / 4; the battle's coin taken, bonus coins kept | PASS |
| Battle slow motion | 608 frames in 10 s normally, 304 with it on | PASS |
| Controller rumble | The Ally's controller accepts the rumble; counter and hit send it | PASS (not felt by hand) |
| One-screen layout | 16:9 window in battle: album panel at the top middle, Mario, enemies and HP all visible | PASS |
| Save found from the title screen | Continuing a file from the title: the remaster first saw the file select's copy of the save (0x082C34DC) and kept it, so coins, healing, refunds and the block wrote where the game never looks. Now it looks again every second and takes the live copy (0x082BE77C); poking coins into each copy showed only the live one changes the counter | FIXED, PASS |
| Brand-new saves, start to finish | All save slots emptied, a new game, the intro skipped, the game started again, the new file continued from the title, World 1-1, first Goomba: coins (+8 and the counter went up), a used Jump given back, a sticker drop; the same with only the default options | PASS |
| Counter on a brand-new save | World 1-1 Goomba, B held from 12 frames before its hit: "Perfect block! Counter -2", Goomba 5 to 3 HP, Mario's HP held, the Countered picture. Before the fix the battle records weren't found: their type numbers move from one start to the next | FIXED, PASS |
| Rumble after battle | An effect repeated until the next rumble began, so the win's never stopped. Each now stops after its time, and finished ones are dropped every frame | FIXED (not felt by hand) |
| Counter timing (stricter) | World 1-1 Goomba, B pressed 15/13/10/8/7 frames before its hit: only 13 and 10 counter, the others are the game's own guard (19 HP). Late presses no longer counter | PASS |
| Running away by mashing | From a cold boot (the battle scripts load at boot): File 1, World 1-1, Goomba, Run Away tapped. No A: "Mash A to run away!", Mario trips, the battle goes on. A every 7 frames: he gets away | PASS |
| Mod music off | The TTYD pack's 83 music files moved to their own pack; with it off the next start uses 120 files, none of them music | PASS |
| Sticker pictures original | Unit test: a texture pack's sticker folder left out, any case, other folders kept | PASS (not looked at in the game) |
| Hold START, album on tap | Unit test of the START press/hold logic. The window's album hiding and the speed-up weren't tried by hand | Not tried in the window |
| Block cue | World 1-1 Goomba: its first attack learned (64 frames from leaving its spot to the hit); from then the shine came 9 frames before the hit, B pressed on it gave "Perfect block! Counter -2". No false shine as the battle opens or during Mario's jumps (both seen, then fixed) | PASS (shine not looked at in the window) |
| Star Points | Unit test of the formula; a World 1-1 Goomba win at level 1 gave +2 Star Points | PASS |
| Run-away rating sounds | Mario's run script written with the Good/Great/Excellent sounds and compiled with gibberish; the remaster's edits turn the game's own file into exactly that file (byte for byte). Cold boot, World 1-1, mashing: the recorded sound has the extra sounds during the mash and he gets away; no mashing: he stays in the battle | PASS |
| Sticker randomizer | On, seed 7: the remaster made the shuffled file from the game (same size, 343 stickers moved), the next start used it, and a World 2 room's Jump spot held a Worn-out Jump instead. Unshuffled copy: the Jump came back. Town entries unchanged. Unit test: same seed same result, town kept, sizes kept | PASS |
| Mod packs | TTYD, boss defense, skippable dialogue and skip intro as separate packs: the menu's choices decide which are used at the next start | PASS |
| Skip Intro mod (community) | New game starts at the Sticker Fest, past the storybook, on the EU game | PASS |
| Boss defense mod | Loads; it's the same file the TTYD pack already carried | PASS (not fought a boss) |
| Skippable dialogue mod | Loads; it turns on the game's own message skip everywhere (read with gibberish). Its effect matched Fast text, so it's off by default | PASS (loads) |
| install-mod.ps1 | Installed all three, moved an old loose install into the ttyd pack, split the shared boss file | PASS |
| Journal tab | Shows in the controller menu with every heading and hint | PASS |
| Skip the intro | New game → wrecked town → save written to the empty File 1 → restart → Continue → fixed Decalburg, 15 starter stickers in the album | PASS |
| Widescreen | Sticker Star's 512x400 top screen is now widened (it was stretched before) | PASS |
| Memory addresses | Coins 0, HP 20/20, album pages 2 read at a new game | PASS |
| Cheats in the real game | Infinite HP, max HP 175, 9999 coins: the game's own HUD showed 175 max HP and 9999 coins | PASS |
| Menu (all tabs) | Scripted presses on every tab: options change, save, Style presets, Turn all off | PASS |
| Original game preset | Style → Original game turns every option off | PASS |
| Battle detection | Simulated battle music: win, perfect, boss, run away, ending | PASS (simulated) |
| Rewards, heal, levels, streak | Simulated wins: +3 coins and +5 HP; boss perfect +58 coins, two level-ups, max HP 25 → 30 | PASS (simulated) |
| Boss checkpoint | Simulated boss start saves the state | PASS (simulated) |
| Achievements | Simulated: Paper Cut, Not a Scratch, Royal Rumble, Sticker Star fired once each. Real: Festival Crasher in Decalburg | PASS |
| RecompLauncher link | `RL_ACH_TEST=1` log shows `save_loaded` and the events | PASS |
| Achievement list | Written by Zakuro itself, 16 achievements | PASS |
| recomplauncher.json | Checked against RecompLauncher's schema | PASS |
| TTYD pack installer | Unpacked the pack: 203 game files, 1164 pictures | PASS |
| TTYD mod on / off | On: "200 files replaced, 3 added", the look changes. Off: the game as shipped. Music detection works both ways | PASS |
| Texture pack on / off | Visible difference in Decalburg | PASS |
| Fast text | Speech boxes found in every screenshot that has one (0.93+), never elsewhere (0.24 at most), with and without the TTYD pack; text cleared during free roam | PASS |
| Windowed start | The app opens, the remaster loads, no errors | PASS (not looked at on screen) |

## Not tested yet

- **macOS and Linux**, beyond starting.
- **Real Android phones**: speed, heat, sound, other makers' graphics drivers, controllers, and Paperize by finger.
- **The whole game from start to finish.** Levels were opened one by one with a complete save; nobody has played
  the story through on this yet.
- **Boss battles for real.** Bosses were only simulated, except the Bowser Jr. battle the block cue was tried in.
- **The new menu with a real controller**, and dragging the mini map: the window was checked with key presses only.
- **Paperize**: the paper sheet showed garbage for one player in v0.1.0. There's a likely fix since v0.2.0, but it never
  happened in tests, so it isn't confirmed.
- **A crash in battle after using a hammer** (one report, v0.1.0) was never seen again, so its cause isn't known.
- **The end-of-battle banner** after a perfect win.
- **Rumble strength**, and **slow motion's sound** at half speed.
- **Autosave** over a long session, and other PCs than the one this was made on.
- **World 2-6 achievements** by playing there.

## Known issues

- **New stickers only show after sorting** (START in the album) or the next time the album page is redrawn.
- The block and counter use the EU 1.0 game's memory layout.
- **More album pages cheat is untested** and could show odd pages. Leave it off unless you're testing.
- **Stats and XP are shared by all save files** on the PC, not kept per save file.
- **"3ds" isn't one of RecompLauncher's listed consoles yet**, so the achievement list may need the
  site team to add it.
- With the game file mod changed, use the menu's switch and restart the game; it can't change mid-game.
