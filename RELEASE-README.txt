Paper Mario: Sticker Star on PC (Remaster)  --  BRING YOUR OWN GAME
====================================================================

Version 1.1. Found a bug? Please tell us (never attach game files or save states):
  https://github.com/meandmydawgcoco-collab/sticker-star-pc/issues
Your saves are backed up automatically at every start.

This zip contains NO game files. You need your own decrypted copy of the game,
dumped from your own 3DS with GodMode9.
The Remaster features need the European version (00040000000A5F00); other
versions run the plain game, with no Remaster tab in the menu.

1. Double-click "Play Sticker Star.exe".
2. Pick your decrypted game (.cia, .3ds, .cci or .cxi).
3. The first time, it recompiles the game into PC code (about 20 minutes).
   If gcc isn't installed, it offers to install it (MSYS2, about 500 MB).
   After that, every click goes straight to playing.

Playing on an Android phone: double-click "Make the phone file (Android).bat", pick your game and wait about 20 minutes.
  Copy the .so file it makes and your game to the phone by USB, install the app (the .apk on the release page),
  then "Add a game" and "Add phone file" in it. The .so is made from your game: please don't share it.

Controls: your controller works like the 3DS's buttons.
  Left stick click, playing .. Remaster menu: options, cheats, progress, display, save states
                               (D-pad or stick moves, A picks, B goes back, LB / RB change tabs)
  F2 (keyboard) .............. the same menu (arrows, Enter, Esc goes back, Q / E change tabs)
  LT / RT in battle .......... choose which enemy your sticker hits
  Right stick up (or M) ...... mini map on / off; down (or N) its icon list; left / right zoom
  Esc or the Home button ..... Zakuro's menu
  F11 ........................ full screen on / off

To play the game exactly as it shipped: Remaster tab, Settings presets, "Original game".

Portable mode (keep everything in this folder, nothing in AppData on C:):
  Make a new folder named "portable" (or an empty file named "portable.txt") next to zakuro.exe, then start
  "Play Sticker Star.exe". Settings, saves, backups, mods, logs, caches, the recompiled game and Zakuro's
  downloaded tools then all go in that folder, and the mod scripts below install there too.
  Your earlier data stays in AppData: the first start lists its folders, to move into "portable" yourself.
  (A C compiler you install, like MSYS2's gcc, is still the system's own.)

TTYD-style pack (optional, bring your own download):
  powershell -ExecutionPolicy Bypass -File install-ttyd-pack.ps1 "C:\path\to\the-pack.zip"
  It can be turned off in the Remaster tab, Mods and randomizer.

Other community mods (optional, bring your own download), each with its own row in Remaster, Mods and randomizer:
  powershell -ExecutionPolicy Bypass -File install-mod.ps1 "C:\path\to\mod.zip" boss-defense
  powershell -ExecutionPolicy Bypass -File install-mod.ps1 "C:\path\to\mod.rar" skippable-dialogue
  powershell -ExecutionPolicy Bypass -File install-mod.ps1 "C:\path\to\mod.zip" skip-intro

Source, help and the Zakuro patch:
  https://github.com/meandmydawgcoco-collab/sticker-star-pc

Zakuro and 3dsrecomp are by fearkov (MIT, LICENSE-zakuro.txt).
Paper Mario: Sticker Star is (c) Nintendo / Intelligent Systems. Not affiliated with Nintendo.

REQUEST A FEATURE
Is there something you'd like to see? Open an issue at
https://github.com/meandmydawgcoco-collab/sticker-star-pc/issues/new
and describe it. Feature requests are shared across all of these game ports,
and we'll try to add them to every game, not just this one.
