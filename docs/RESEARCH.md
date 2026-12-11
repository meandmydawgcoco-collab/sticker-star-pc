# Community feedback and what this remaster does about it

Sources: reviews (GameSpot, GamesRadar, PocketGamer, RPGFan, Engadget, Nintendo World Report,
Nintendo Life's "Soapbox" retrospective), forum threads (Nintendo Life, GiantBomb), fan improvement
projects (EarlyGame's "Fans are fixing Mario's most divisive game"), Nintendo's Iwata Asks interview,
and the remaster brief this project was started from. Reddit threads in the brief point the same way.

Every change below is **optional** and **off in "Original" mode**. The original game is always one
setting away.

## What players dislike

| Complaint | Why it frustrates | What this remaster does | How hard | Risk | Optional |
| --- | --- | --- | --- | --- | --- |
| Battles give nothing back (no XP) | Fighting costs stickers and gives no progress, so players avoid enemies | **Battle rewards**: bonus coins for each win, more for a win streak | Small (memory) | Low | Yes |
| No levelling | No sense of growing stronger | **Level-ups**: wins give XP, each level adds 5 max HP (up to 175) and refills HP | Small (memory) | Low: only raises max HP, which the game's own HP-Up hearts do too | Yes |
| Basic Jump and Hammer are consumables | Running out of basic attacks feels bad | **Not done yet.** It needs the game's sticker ID numbers, which aren't worked out. Battle rewards give coins to buy more instead | Medium (album layout) | Medium: writes into the album | — |
| Bosses need the right Thing | Without it a boss fight drags on | **Boss retry checkpoint**: the moment before a boss is saved, retry from the X menu; battle speed up to 4x | Small | Low | Yes |
| Too much reading, slow battles | Long dialogue and animations | **Fast text**, **battle speed** (2x, 4x), **game speed** | Small | Low | Yes |
| Obscure puzzles, backtracking | Easy to get stuck | Not changed in the game's own script (see "Not possible yet"). Save states let you experiment safely | Large | — | — |
| Identical Toads, thin story, Kersti | Story and presentation | Not changed (needs the game's script and text tools) | Large | — | — |
| No partners | Less variety | Not added (a whole new battle actor) | Very large | — | — |

## What players like (kept as it is)

- The look: paper craft worlds, the art direction and the music. Nothing here changes them, unless
  you turn on the optional TTYD-style texture and mod pack.
- The sticker idea itself and the resource puzzle it makes. Stickers are never removed or made free
  unless you turn on a cheat.
- Thing stickers as big, funny moments. They stay as they are.
- The humour and the localisation.

## Not possible yet, and why

These need changes to the game's own code or script data that would take reverse engineering far
beyond what a memory-level remaster can do safely:

- New battle commands, partners, enemy weakness display, cheaper battle spinner, free running away, hints for which Thing sticker a spot needs (these need more of the game's memory mapped out first).
- Kersti hints, new dialogue, unique NPCs, a boss journal inside the game's own menus.
- Sticker crafting, combining and sorting inside the game's album screen.
- A required-item tracker on the game's own map.

What is done instead lives in Zakuro's X menu, which works over the game: the gameplay options, a
statistics page, achievements and the cheat menu. See [FEATURES.md](FEATURES.md).

## Found while building the remaster

- **Save data** is one 9904-byte block in memory, the same as a `pm4_N.bin` save file, found by its
  16-byte header. Coins +0x148, HP +0x14C, max HP +0x150, album +0x1E0, pages +0xD24, story flags +0x1B50.
  There is no checksum.
- **Album**: pages 0xA0 apart, each a 10-byte header and 15 stickers of {id, tilt, marker, x, y}.
  Sticker IDs were read from the player's own game (its item table); none are listed online.
- **Battle**: Mario and every enemy are records of {class, id, attack, HP, max HP}. The save's HP is
  copied from Mario's battle record, which is why the first heal fix was undone after a battle.
- **Intro**: the game plays its opening while the save's play time is 0; a save with play time set and
  the story flags from right after the intro continues straight to the world map.

## Game data, read with the community tools (December 2026)

Tools: gibberish (KSM scripts, 794 of 796 decompile), pm4utils' kdm.py and savefile.md (KDM data files,
save layout), carcillante (kdm_dispos_data). All run on the user's own extracted files, nothing kept in the repo.

- **Placements (kdm_dispos_data.bin)**: 424 rooms; 2981 map objects (102 hidden blocks `BLOCK_KAKURE`,
  15 hidden ? blocks, 82+12 doors...) and 964 field items (463 battle stickers, 27 HP-Up hearts `IC_HP_PLUS`,
  Things `REAL_*`, scraps `PK_*`). Each field item is a 40-byte record: name, type (both 4-byte offsets of
  strings in the file), type list, x/y/z, rotation, a bool, flag offset, peel info.
- **Collected flags**: flag offset < 10000 is a bit in the save's global flag array (save +0x1B44), 10000+
  is a bit in the area array (+0x1E04, cleared on leaving a level). Bit order is low bit first: on the
  100% save all 13 globally kept HP-Up hearts read as collected this way.
- **Current room**: the live save block holds the area at +0x48 and the room at +0x58 (`mac_1_31`, `wld`
  on the world map).
- **Sticker randomizer**: swapping the type offsets between sticker records keeps the file the same size.
  Tested: a shuffled file as a mod pack changed the sticker on Decalburg's fence. (kdm.py's rebuild from
  JSON is 57 KB smaller than the original, so in-place swaps are the safer route.) Prototype:
  tools/randomize_stickers.py in the working folder.
- **Targeting**: Mario's attack scripts call `mario_default_check_target_func` → `battle_unit_auto_target`
  and `battle_unit_get_target_random`, both engine code. Manual targeting means finding the engine's target
  list in memory, not a script edit.
- **Bosses**: started from map scripts with `npc_call_battle(<boss npc>, setup_normal)`, each with its own
  room gimmicks (`sub_bossbtl_gimmick_*`). A Boss Rush would chain room warps, not one arena.
