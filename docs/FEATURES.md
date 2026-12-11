# Features

Everything here lives in Zakuro's in-game menu: **click the left stick** on a controller, or press **F2** on a
keyboard. Switch tabs with LB/RB (Q/E or Page Up/Down on a keyboard), move with the D-pad or
arrows, change a row with A (Enter). Settings are saved per game in
`%APPDATA%\zakuro\qol\00040000000A5F00-*.toml`.

## Remaster tab

| Row | Choices | Remaster default | What it does |
| --- | --- | --- | --- |
| Style | Original game / Remaster / Custom | Remaster | **Original game** turns every option below off: the game plays exactly as it shipped. **Remaster** puts the recommended values back. Changing any row makes it Custom. |
| Battle rewards | Off / On | On | Bonus coins after each win: 3, +2 per win in a row (up to +10), +5 for a perfect win, +50 for a boss. |
| Heal after battle | Off / 25% / 50% / Full | 25% | Gives back part of your max HP after a win. |
| Level-ups | Off / On | Off | Like Thousand-Year Door: a win gives Star Points, each enemy's level less Mario's, times 0.5 for one or two enemies (0.55 / 0.65 / 0.75 for three / four / five or more), at least 1 and at most 100. Sticker Star has no enemy levels, so one is half its max HP plus twice its attack (a Goomba is 6). 100 Star Points is a level: +5 max HP up to the game's own 100, and a full heal. |
| Battle speed | 1x / 2x / 4x | 1x | Runs the game faster only while a battle is on. |
| Boss checkpoint | Off / On | On | Saves a state the moment a boss battle starts. "Retry boss" loads it. |
| Autosave | Off / 5 / 10 / 15 min | 10 min | A rotating save state (3 kept), never taken during a battle. "Load newest autosave" is in the Save states tab. |
| Sticker drops | Off / Sometimes / Always | Sometimes | A chance of a free sticker after each win (Jump, Hammer, shiny ones, Mushroom, Fire or Ice Flower). It goes into an empty spot in your album; press START in the album to see it. |
| Timed block | Off / Block / Block + counter | Block + counter | In battle, press A (B on an Xbox pad) just before an enemy's attack lands, a window of about a fifth of a second inside the game's own guard timing; holding it after is fine: no damage, and a "Blocked!" star pops up. With counter, the attacker loses 2 HP (never its last point, so the game still decides the win) and a "Countered!" star pops up. Slightly early or late is the game's own guard (1 less damage). Mashing A doesn't count. |
| Warp to a level | Off / a level | Off | Cheats tab, for testing: pick a level by its name (all 6 worlds, Decalburg, Surfshine Harbour), the game restarts with your progress standing on it on the map (pick the same file, Continue, press A). |
| TTYD pack's win banner | always | | The TTYD-style pack's "You got 0 Star Points!" picture always says 0, so it's always left out and the game's own banner shows; with Level-ups on, the real count is in the message after the battle. |
| Widescreen edges | (with widescreen) | | With the top screen wider, the game is told the screen's that wide when it decides what's in view, so things at the sides don't pop in late. |
| Choose target | Off / On | On | In battle, LT / RT (ZL / ZR) picks which enemy your stickers go for, before or after you pick the sticker. The game's own red marker moves to it and nobody moves: the one call an attack makes to the game's target picker first goes through a few lines of Zakuro's that put your pick in, and the picker itself is left as it is. Stickers that hit several enemies still hit them all. Off puts the game's own picker back. |
| Mini map (test) | Off / On | Off | A proof of concept: a small map in the top right while exploring, drawing where Mario's walked in the room and a red dot for him. Fresh in each room, hidden in battles. |
| Block cue | Off / On | On | A gold star shines on Mario's glove (and a light buzz) before an enemy's hit lands, brightest at the moment to press, from its very first attack: the remaster watches the enemy close in and works out when it'll reach Mario. Every enemy type, Bowser Jr. too. An attack that doesn't come over (a throw) gets it once its timing's been seen. No shine during Mario's own turn. |
| Jump & Hammer never run out | Off / On | On | Out of battle, when your album has no Jump (or no Hammer) left, one comes back. |
| Give back Jumps & Hammers after battle | Off / On | On | Plain Jump and Hammer stickers used in a battle come back to the same spot afterwards, so basic attacks are free (like the Sticker Comet mod's permanent basics). Shiny and other stickers are still used up. |
| Difficulty | Normal / Hard / Very hard | Normal | Hard: enemies get 1.5x HP, each hit on Mario costs 1 more HP, and the coins a battle gives are halved. Very hard: 2x HP, +2 damage, a quarter of the coins. The remaster's own bonus coins aren't cut. |
| Battle slow motion | Off / Hold ZL / Always | Off | Half speed in battles, to time the Battle Spinner and action commands. |
| Controller rumble | Off / Light / Strong | Light | Rumble on a block, a counter, a hit you take, a win and a new sticker. |
| One-screen layout | Off / On | On | Needs Display > Smart layout. One 16:9 picture: a small corner map out of battle; in battle the sticker album is a panel at the top middle, over the sky. |
| Album while exploring | Shown / On tap | On tap | With the one-screen layout: out of battle the album corner is hidden, and shows for 4 seconds after you tap the screen or press SELECT or START. Menus and battles as before. |
| Hold START for 4x speed | Off / On | On | Holding START a third of a second runs the game 4 times as fast while held; a shorter press is START as always (given to the game when you let go). |
| Skip the intro | Off / On | Off | For a NEW game: once you reach the wrecked Decalburg, Zakuro writes a save just after the intro into your first empty save slot (never over a used one), backs up your saves and restarts the game. Continue that file, pick Decalburg on the map, and you're in the fixed town with 15 starter stickers (4 Jump, 2 Shiny Jump, 4 Hammer, Shiny Hammer, 2 Mushroom, Fire Flower, Ice Flower). |
| Save backups | Off / On | On | Copies the game's own save files to `%APPDATA%\zakuro\backups\00040000000A5F00` at every start (10 kept). "Back up saves now" does it on demand. |
| Game speed | 1x–4x | 1x | The whole game, all the time. |
| Fast text | Off / On | Off | Speeds the game up while a speech box is on screen. Works with and without the TTYD pack. |
| Texture pack | Off / On | On if installed | Turns the HD texture pack on and off straight away. |
| Game file mods | Off / On | On if installed | All game file mods at once, on and off. Takes effect the next time the game starts. |
| Sticker randomizer | Off / On | Off | Shuffles which battle sticker lies at each spot in the world, same-size stickers trading places. Made by the remaster from your own game's placement file (nothing downloaded or shipped). Things, HP-Up hearts, coins, Decalburg (its tutorial) and Toads' gifts stay as they were. From the next start; save states made before keep the old stickers. |
| Running away | Game's own / Mash A | Mash A | After tapping Run Away, mash A while Mario runs: the screen darkens as you go, the game's own Good, Great and Excellent sounds play as you get a third, two thirds and all the way there, and he gets away once it's dark. Against stronger enemies (their HP together over 20, over 80) only every 2nd or 3rd press counts. The game's own run has a roll that can fail before the mash and a 50% chance to get away without it; this takes both out, by changing two numbers in your own game's battle scripts (made by the remaster, nothing shipped). Battles that don't let you run stay that way. From the next start. |
| Randomizer seed | 1 to 99 | 1 | Which shuffle: a seed always gives the same stickers, so it can be shared. |
| Mod: TTYD-style pack | Off / On | On | The TTYD pack's models and files (its pictures are the Texture pack row). |
| Mod music | Original / TTYD-style pack's | TTYD-style pack's | Original: the game's own music everywhere with the pack's looks kept (the pack's music is moved to a pack of its own, ttyd-music). From the next start. |
| Sticker pictures | Original / Texture pack's | Texture pack's | Original: the texture pack's sticker pictures (its sticker folder) left out, the rest of it kept. Changes at once. |
| Mod: Royal Sticker boss defense | Off / On | On | HunterXuman's mod: Royal Sticker bosses defend like Shiny enemies; Bowser Jr. and Whomp lose their defense. (The TTYD pack carries the same file; installing this mod gives it its own switch.) |
| Mod: Skippable dialogue | Off / On | Off | Turns on the game's own message skip everywhere. |
| Mod: Skip intro (community) | Off / On | Off | Starts a new game at the Sticker Fest, past the storybook. |

## Journal tab

Hints written from guides and the Super Mario Wiki: which Thing sticker each boss and story spot needs and where
to find it, all 16 HP-Up Hearts, and what's behind every secret door. "May" marks spots the guides disagree on.

## Cheats tab

Off by default. **Turn all on** / **Turn all off** at the bottom.

- Infinite HP
- Max HP: Off / 100 / 175
- 9999 coins
- More album pages (untested, see Known issues)

While any cheat is on, achievements are paused and RecompLauncher is told the session is casual.
Cheats only write the values while they're on; turning them off leaves your save as it is then.

## Progress tab

Your achievements (★ earned, ☆ not yet) and statistics: battles won, perfect wins, bosses beaten,
battles run away from, best win streak, bonus coins earned, level, XP and time played.

## Achievements

16 achievements, listed for RecompLauncher in [achievements/sticker-star-pc.json](../achievements/sticker-star-pc.json).
They are sent as events through RecompLauncher's achievements link when the game is started from
it, and shown as a message in the game either way. Nothing is earned while a cheat is on.

## How it knows what's happening

Sticker Star has no debug symbols to lean on, so the remaster reads two things:

- **The music.** Zakuro records which game files are read; the battle, boss, victory and ending
  music each have their own file. This is how battles, wins, perfect wins and bosses are found.
- **Memory.** Coins, HP, max HP and the current area (Decalburg, World 1-6) sit at fixed places in
  the game's save data in memory.
