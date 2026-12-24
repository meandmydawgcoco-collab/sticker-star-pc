Paper Mario: Sticker Star on PC (Remaster)  --  Linux and macOS  --  BRING YOUR OWN GAME
=======================================================================================

THESE BUILDS ARE UNTESTED. They are built automatically and start on a build machine, but nobody has played the game
on a Mac or a Linux PC with them yet. Please try them and tell us how it goes, good or bad:
  https://github.com/meandmydawgcoco-collab/sticker-star-pc/issues
Attach zakuro.log (see "Where things are"). Never attach game files or save states.

This contains NO game files. You need your own decrypted copy of the game, dumped from your own 3DS with GodMode9.

Linux (64-bit PC, made on Ubuntu 22.04, needs the ALSA sound library that desktop systems have)
  1. AppImage: let it run, then start it. In a file manager: right-click, Properties, allow running as a program. Or:
       chmod +x Play-Sticker-Star-linux-x86_64.AppImage
       ./Play-Sticker-Star-linux-x86_64.AppImage
     Or unpack the .tar.gz and start ./zakuro
  2. A graphics driver with Vulkan makes the 3D fast (mesa-vulkan-drivers for AMD and Intel).

macOS (11 or newer: arm64 is for Apple silicon, x86_64 for Intel)
  1. Open the .dmg and drag "Play Sticker Star" onto Applications (or unpack the .zip).
  2. Open it. macOS refuses the first time, since the app isn't signed by a registered developer:
     open System Settings, Privacy & Security, scroll down and click "Open Anyway".
  Nothing else to install: MoltenVK, which draws the 3D, is inside.

Then, on both
  1. Pick the folder your decrypted game is in (.cia, .3ds, .cci or .cxi) and click the game.
  2. Take "Recompile" when it's offered. It turns the game into code for your computer once, about 20 minutes, and the
     game runs much faster after. Without a C compiler (gcc or clang) it offers to download Zig, a free one.

Where things are (saves, backups, mods, zakuro.log)
  Linux:  ~/.local/share/zakuro   (or in $XDG_DATA_HOME)
  macOS:  ~/Library/Application Support/zakuro
  Portable mode (Linux): make a folder named "portable" next to the zakuro program (unpack the .tar.gz for this)
  and everything stays in it.

Controls: your controller works like the 3DS's buttons.
  Left stick click or F2 ..... Remaster menu: options, cheats, progress, display, save states
  LT / RT in battle .......... choose which enemy your sticker hits
  Right stick up (or M) ...... mini map on / off
  Esc ........................ Zakuro's menu
To play the game exactly as it shipped: Remaster tab, Settings presets, "Original game".

For an Android phone: the app needs your game's "phone file" for full speed, which this makes (about 20 minutes):
  zakuro --recompile-for-android <your game> <a folder> --download-compiler

Zakuro and 3dsrecomp are by fearkov (MIT, LICENSE-zakuro.txt). MoltenVK is by the Khronos Group (Apache 2.0).
Paper Mario: Sticker Star is (c) Nintendo / Intelligent Systems. Not affiliated with Nintendo.

REQUEST A FEATURE
Is there something you'd like to see? Open an issue at
https://github.com/meandmydawgcoco-collab/sticker-star-pc/issues/new
and describe it. Feature requests are shared across all of these game ports,
and we'll try to add them to every game, not just this one.
