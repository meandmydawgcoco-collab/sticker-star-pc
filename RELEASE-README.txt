Paper Mario: Sticker Star on PC (Remaster)  --  BRING YOUR OWN GAME
====================================================================

BETA: not every feature has been tried by hand yet. Your saves are backed up automatically.

This zip contains NO game files. You need your own decrypted copy of the game,
dumped from your own 3DS with GodMode9.

1. Double-click "Play Sticker Star.exe".
2. Pick your decrypted game (.cia, .3ds, .cci or .cxi).
3. The first time, it recompiles the game into PC code (about 20 minutes).
   If gcc isn't installed, it offers to install it (MSYS2, about 500 MB).
   After that, every click goes straight to playing.

Controls: your controller works like the 3DS's buttons.
  Left stick click, playing .. Remaster menu: options, cheats, progress, display, save states
  F2 (keyboard) .............. the same menu (arrows, Enter, Q/E for tabs, Esc to close)
  Esc or the Home button ..... Zakuro's menu
  F11 ........................ full screen on / off

To play the game exactly as it shipped: Remaster tab, Style, "Original game".

TTYD-style pack (optional, bring your own download):
  powershell -ExecutionPolicy Bypass -File install-ttyd-pack.ps1 "C:\path\to\the-pack.zip"
  It can be turned off in the Remaster tab (Texture pack, Mod: TTYD-style pack).

Other community mods (optional, bring your own download), each with its own row in the Remaster tab:
  powershell -ExecutionPolicy Bypass -File install-mod.ps1 "C:\path\to\mod.zip" boss-defense
  powershell -ExecutionPolicy Bypass -File install-mod.ps1 "C:\path\to\mod.rar" skippable-dialogue
  powershell -ExecutionPolicy Bypass -File install-mod.ps1 "C:\path\to\mod.zip" skip-intro

Source, help and the Zakuro patch:
  https://github.com/meandmydawgcoco-collab/sticker-star-pc

Zakuro and 3dsrecomp are by fearkov (MIT, LICENSE-zakuro.txt).
Paper Mario: Sticker Star is (c) Nintendo / Intelligent Systems. Not affiliated with Nintendo.
