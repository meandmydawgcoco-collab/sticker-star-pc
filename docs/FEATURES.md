# Features

Everything here lives in Zakuro's in-game menu: **click the left stick** on a controller, or press **F2** on a
keyboard. Switch tabs with LB/RB (Q/E or Page Up/Down on a keyboard), move with the D-pad, the left stick or
the arrows (hold to go faster), change a row with left / right, pick or open with A (Enter), go back with B (Esc).
The other menu (**Esc**, or the Home button on a controller) works with a controller too: D-pad or left stick to move,
A to pick, B to go back. A number (the HDR brightness, say) only changes after A: then left and right change it, and A or B is
done. One you changed has a button that puts the usual value back. **Restart the program** there, or Remaster > **Restart the game** in the F2 menu, closes the game and
starts it again, for settings that wait for the next start. Save in the game first.

Settings are saved per game in
`%APPDATA%\zakuro\qol\00040000000A5F00-*.toml`.

## Remaster tab

The first page has the Settings presets, a page for each kind of option, and a few rows used all the time. **A** opens a page,
**B** goes back.

| Row | Choices | Remaster default | What it does |
| --- | --- | --- | --- |
| Settings presets | Remaster (recommended) / Original game / six of your own | Remaster | **Original game** turns every option below off: the game plays exactly as it shipped. **Remaster** puts the recommended values back. The six others keep all of the Remaster and Display settings under a name of yours. The row shows the one in use, with "(changed)" once something is different, or Custom when it was never saved. |
| Game speed | 1x–4x | 1x | The whole game, all the time. |
| Fast text | Off / On | Off | Speeds the game up while a speech box is on screen. Works with and without the TTYD pack. |
| Stuck? Back to the room's entrance | | | Puts Mario back where he came into the room he's in. Not a cheat. |

### Battle

| Row | Choices | Remaster default | What it does |
| --- | --- | --- | --- |
| Timed block | Off / Block / Block + counter | Block + counter | In battle, press A (B on an Xbox pad, Circle on a PlayStation pad) as an enemy's attack lands: any time from when the gold Block cue appears until a moment after the hit, so a slow screen or controller doesn't make you miss it; holding it after is fine: no damage, and a "Blocked!" star pops up. With counter, the attacker loses 2 HP (never its last point, so the game still decides the win) and a "Countered!" star pops up. Mashing A doesn't count. |
| Block cue | Off / On | On | A gold star shines on Mario's glove (and a light buzz) before an enemy's hit lands, brightest at the moment to press, from its very first attack: the remaster watches the enemy close in and works out when it'll reach Mario. An attack made from where the enemy stands (a Snifit's shot, a Boomerang Bro's throw) is timed from the moment the game starts it, with each enemy type's time built in, so it shines on its first attack too. When enemies attack one after another, each gets its own shine. Every enemy type, Bowser Jr. too. No shine during Mario's own turn. |
| Choose target | Off / On | On | In battle, LT / RT (ZL / ZR) picks which enemy your stickers go for, before or after you pick the sticker. The game's own red marker moves to it and nobody moves: the one call an attack makes to the game's target picker first goes through a few lines of Zakuro's that put your pick in, and the picker itself is left as it is. Stickers that hit several enemies still hit them all. Off puts the game's own picker back. |
| Enemy HP | Off / On | Off | In battle, each enemy's own HP in a small list on the right, front to back (the game only shows them added together). The one picked with Choose target is marked. |
| Running away | Game's own / Mash A | Mash A | After tapping Run Away, mash A while Mario runs: the screen darkens as you go, the game's own Good, Great and Excellent sounds play as you get a third, two thirds and all the way there, and he gets away once it's dark. Against stronger enemies (their HP together over 20, over 80) only every 2nd or 3rd press counts. The game's own run has a roll that can fail before the mash and a 50% chance to get away without it; this takes both out, by changing two numbers in your own game's battle scripts (made by the remaster, nothing shipped). Battles that don't let you run stay that way. From the next start. |
| Difficulty | Normal / Hard / Very hard | Normal | Hard: enemies get 1.5x HP, each hit on Mario costs 1 more HP, and the coins a battle gives are halved. Very hard: 2x HP, +2 damage, a quarter of the coins. The remaster's own bonus coins aren't cut. |
| Battle speed | 1x / 2x / 4x | 1x | Runs the game faster only while a battle is on. |
| Battle slow motion | Off / Hold ZL / Always | Off | Half speed in battles, to time the Battle Spinner and action commands. |
| Boss checkpoint | Off / On | On | Saves a state the moment a boss battle starts. "Retry boss" loads it. |

### Rewards and stickers

| Row | Choices | Remaster default | What it does |
| --- | --- | --- | --- |
| Battle rewards | Off / On | On | Bonus coins after each win: 3, +2 per win in a row (up to +10), +5 for a perfect win, +50 for a boss. |
| Heal after battle | Off / 25% / 50% / Full | 25% | Gives back part of your max HP after a win. |
| Level-ups | Off / On | Off | Like Thousand-Year Door: a win gives Star Points, each enemy's level less Mario's, times 0.5 for one or two enemies (0.55 / 0.65 / 0.75 for three / four / five or more), at least 1 and at most 100. Sticker Star has no enemy levels, so one is half its max HP plus twice its attack (a Goomba is 6). 100 Star Points is a level: +5 max HP up to the game's own 100, and a full heal. |
| Sticker drops | Off / Sometimes / Always | Sometimes | A chance of a free sticker after each win (Jump, Hammer, shiny ones, Mushroom, Fire or Ice Flower). It goes into an empty spot in your album; press START in the album to see it. |
| Jump & Hammer never run out | Off / On | On | Out of battle, when your album has no Jump (or no Hammer) left, one comes back. |
| Give back Jumps & Hammers after battle | Off / On | On | Plain Jump and Hammer stickers used in a battle come back to the same spot afterwards, so basic attacks are free (like the Sticker Comet mod's permanent basics). Shiny and other stickers are still used up. |

### Mini map

| Row | Choices | Remaster default | What it does |
| --- | --- | --- | --- |
| Mini map | Off / On | Off | A live map in the top right while exploring: the room's real floor plan (read from your own game's files, higher ground is lighter), Mario with the way he faces, enemies where they are right now (a beaten one is gone), ? Blocks and stickers still there, hidden blocks, Paperize spots, Save Blocks, Heart Blocks, exits, pipes, doors, Toads and signs. Small arrows mean higher up or lower down. Hidden in battles, menus and on the world map. Controller: flick the right stick up to show or hide it, down for the icon list, left / right to zoom. Keyboard: M and N. It has its own plain icons; put your own pictures (same file names, .png) in the game's mods folder under `minimap-icons` to use those instead. |
| Zoom, size, opacity | a few steps | Whole room, Medium, 85% | With a mouse the map can be dragged anywhere; double-click puts it back. |
| Show enemies / secrets / collectibles / places / coins | Off / On | On (coins Off) | Which icons it draws. Secrets are a spoiler: turn them off to find things yourself. |
| Debug readout | Off / On | Off | What the map read, bottom left: for bug reports. |

### Screen and controls

| Row | Choices | Remaster default | What it does |
| --- | --- | --- | --- |
| One-screen layout | Off / On | On | Needs Display > Screens > Smart layout. One 16:9 picture: a small corner map out of battle; in battle the sticker album is a panel at the top middle, over the sky. |
| Album while exploring | Shown / On tap | On tap | With the one-screen layout: out of battle the album corner is hidden, and shows for a while after you tap the screen or press SELECT or START; press it again to hide it. It also shows as long as the game's album is open (X), and steps aside while a sticker's description (Y) is up. With the album open, LT / RT (ZL / ZR) change its tabs. |
| Small screen: stays for | 2 s / 4 s / 8 s / 15 s / 30 s / Until I hide it | 4 s | How long it stays after a tap, SELECT or START. |
| Small screen: place | Top left / Top right / Bottom left / Bottom right / Center / Bottom center | Top left | With the one-screen layout: where the album or map shows while exploring. The mini map uses the top right corner. |
| Small screen: size | Small / Medium / Large / Very large | Small | How big it is while exploring. In battle the album panel keeps its own size. |
| D-pad moves Mario | Off / On | Off | The D-pad works like the left stick while exploring and on the World Map. While the album is open or shows, it moves around in the album as before. |
| Controller rumble | Off / Light / Strong | Light | Rumble on a block, a counter, a hit you take, a win and a new sticker. |
| Hold START for 4x speed | Off / On | On | Holding START a third of a second runs the game 4 times as fast while held; a shorter press is START as always (given to the game when you let go). |
| Pause while this menu is open | Off / On | On | The game waits while you're in the menu. |

With the top screen wider, the game is also told so when it decides what's in view, so things at the sides don't pop in late.

### Saves and new game

| Row | Choices | Remaster default | What it does |
| --- | --- | --- | --- |
| Autosave | Off / 5 / 10 / 15 min | 10 min | A rotating save state (3 kept), never taken during a battle. "Load newest autosave" is in the Save states tab. |
| Save backups | Off / On | On | Copies the game's own save files to `%APPDATA%\zakuro\backups\00040000000A5F00` at every start (10 kept). "Back up saves now" does it on demand. |
| Skip the intro | Off / On | Off | For a NEW game: once you reach the wrecked Decalburg, Zakuro writes a save just after the intro into your first empty save slot (never over a used one), backs up your saves and restarts the game. Continue that file, pick Decalburg on the map, and you're in the fixed town with 15 starter stickers (4 Jump, 2 Shiny Jump, 4 Hammer, Shiny Hammer, 2 Mushroom, Fire Flower, Ice Flower). |

### Mods and randomizer

| Row | Choices | Remaster default | What it does |
| --- | --- | --- | --- |
| Texture pack | Off / On | On if installed | Turns the HD texture pack on and off straight away. |
| Game file mods | Off / On | On if installed | All game file mods at once, on and off. Takes effect the next time the game starts. |
| Mod: TTYD-style pack | Off / On | On | The TTYD pack's models and files (its pictures are the Texture pack row). |
| Sticker pictures | Original / Texture pack's | Texture pack's | Original: the texture pack's sticker pictures (its sticker folder) left out, the rest of it kept. Changes at once. |
| Mod music | Original / TTYD-style pack's | TTYD-style pack's | Original: the game's own music everywhere with the pack's looks kept (the pack's music is moved to a pack of its own, ttyd-music). From the next start. |
| Mod: Royal Sticker boss defense | Off / On | On | HunterXuman's mod: Royal Sticker bosses defend like Shiny enemies; Bowser Jr. and Whomp lose their defense. (The TTYD pack carries the same file; installing this mod gives it its own switch.) |
| Mod: Skippable dialogue | Off / On | Off | Turns on the game's own message skip everywhere. |
| Mod: Skip intro (community) | Off / On | Off | Starts a new game at the Sticker Fest, past the storybook. |
| Sticker randomizer | Off / On | Off | Shuffles which battle sticker lies at each spot in the world, same-size stickers trading places. Made by the remaster from your own game's placement file (nothing downloaded or shipped). Things, HP-Up hearts, coins, Decalburg (its tutorial) and Toads' gifts stay as they were. From the next start; save states made before keep the old stickers. |
| Randomizer seed | 1 to 99 | 1 | Which shuffle: a seed always gives the same stickers, so it can be shared. |

The TTYD-style pack's "You got 0 Star Points!" picture always says 0, so it's always left out and the game's own banner shows; with Level-ups on, the real count is in the message after the battle.

## Journal tab

Hints written from guides and the Super Mario Wiki: which Thing sticker each boss and story spot needs and where
to find it, all 16 HP-Up Hearts, and what's behind every secret door. "May" marks spots the guides disagree on.

## Cheats tab

Everything here is off by default.

- **Infinite HP**, **Max HP** (100 / 175), **Max coins** (9999), **Full album** (more album pages, untested).
- **Give a sticker**: pick a kind (Jumps, Hammers, Flowers, Things...), then a sticker. Nothing is given until you say
  yes: a question comes up, left / right picks how many (up to 10), A gives, B doesn't. It goes in your album wherever
  it fits; press START in the album to see it. There are also ready-made sets: Starter, Healing, Fire and ice, Secret
  doors. While exploring only.
- **Heal now**.
- **Warp to a level**: pick the world, then the level, and confirm. Your saves are backed up, your progress is written
  as standing on that level, and the game starts again (pick the file it names, Continue, press A).
- **Turn all cheats off**.

While any cheat is on, achievements are paused and RecompLauncher is told the session is casual.
Cheats only write the values while they're on; turning them off leaves your save as it is then.

## Progress tab

- **What's left to find**: every level's Comet Pieces (41) and HP-Up Hearts lying in levels (13), counted from your own
  save. Checked against a save with everything: 41 of 41 and 13 of 13.
- **Achievements** and **Statistics**: battles won, perfect wins, bosses beaten, best win streak, level, XP, time played.

## Display tab

Zakuro's own layout options, and:

| Row | Choices | Remaster default | What it does |
| --- | --- | --- | --- |
| 3D sharpness | 1x to 8x | Zakuro's | How many times the console's resolution the 3D is drawn at. Lower is faster. From the next start. |
| Brightness | 70% to 200% | 100% | The whole picture brighter or darker, right away. Above 100% the brightest parts can turn plain white. |
| Gamma | 0.8 to 2.2 | 1.0 | Above 1.0 brightens the dark and middle parts while white stays white: the better choice for a game that looks dark. |
| Speaker bass cut | Off / On | Off | The game cuts everything under about 250 Hz from its music (a high-pass filter on the music, for the 3DS's tiny speakers), so it sounds thin. Off keeps the bass, like headphones; On is exactly what the console's speakers play. Right away. |
| V-Sync | On / Off | On | On: no tearing. Off: each picture is shown the moment it's done, which can tear but reacts a little sooner. **If the FPS drops suddenly at certain moments, try Off** ([#11](https://github.com/meandmydawgcoco-collab/sticker-star-pc/issues/11)). Right away. |
| Title bar details | On / Off | On | What the emulation is doing, in the window's title, for reports. Off leaves the game's name and the version. Also in Esc > Settings > Interface. |

**Looking for a new version.** At the start the port asks GitHub which version is the latest. If yours is older, a line says so, and Esc shows what's new with three buttons: open the download page, skip this version, or later. Nothing is installed by itself. Turn it off in Esc > Settings > Interface > "Look for a new version at the start". RecompLauncher updates its games itself, so the port doesn't ask when it's started from there.

These three are in every version of the game, the USA one too, and in Zakuro's settings window (Graphics and Sound).
They're kept with the other settings in `sticker-star-settings.toml`.

## Save states tab

Nine slots. Loading one, saving over a used one, and Retry boss all ask first.

## Achievements

16 achievements, listed for RecompLauncher in [achievements/sticker-star-pc.json](../achievements/sticker-star-pc.json).
They are sent as events through RecompLauncher's achievements link when the game is started from
it, and shown as a message in the game either way. Nothing is earned while a cheat is on.

## How it knows what's happening

Sticker Star has no debug symbols to lean on, so the remaster reads two things:

- **The music.** Zakuro records which game files are read; the battle, boss, victory and ending
  music each have their own file. This is how battles, wins, perfect wins and bosses are found.
- **Memory.** Coins, HP, max HP and the current area (Decalburg, World 1-6) sit at fixed places in
  the game's save data in memory; who's fighting comes from the game's own table of fighters.

## Where the settings are in the F2 menu (since v1.1.19)

- **Remaster**: Settings presets, Screen and controls (with the Mini map), Saves and new game, Mods and randomizer (with Battle, Rewards and stickers, Game speed and Fast text), Restart the game, Exit.
- **Display**: Picture (3D sharpness, brightness, gamma, HDR, pixel textures, V-Sync), Screens (layout, widescreen, bottom screen, touch controls), Sound (volume, speaker bass cut), Program and debug (FPS, title bar details, looking for new versions), Controls (since v1.1.20: every key and controller button, hiding the mouse pointer while a controller is used), On-screen messages (since v1.1.21).
- **Settings presets** (Style and My presets until v1.1.19): Remaster, Original game, and six places to keep all of the Remaster and Display settings under a name, to go back to with one press.

## The title screen with one screen (since v1.1.20)

With Display > Screens > **Layout** on "Top screen only", the title and the file select fill the window with the top screen and show the touch screen small at the bottom center, with the smart layout on or off. "Small screen: size" sets its size (Medium at least, so the files can be read). Once a file is loaded, the layout is your own again.

## Controllers and messages (since v1.1.21)

- **Controller layout** (Display > Controls > Controller): Auto, Xbox, PlayStation or Nintendo. Auto (the usual one) calls the buttons what the controller you use calls them and keeps them in the 3DS's places. The others put A, B, X and Y where that controller has them, which on Nintendo is the 3DS's places. Changing a button by hand afterwards still works.
- **Pause** (same page): two controller buttons that pause the game together and go on again, like F1 on the keyboard: Y + RB, Select + RB, Select + LB or Select + Start. Off until you pick one.
- **Esc menu** (same page): two of the same buttons that open the Esc menu and close it again. Off until you pick one.
- **On-screen messages** (Display > On-screen messages): how long they stay (4 seconds), their size (100%), and the time between two (none: a new message takes the old one's place at once). Controller messages can be turned off there too.
