# Opulent Casting Bars for WoW 3.3.5a

[Leer en español](README.es.md)

A port of **Opulent Casting Bars** to World of Warcraft 3.3.5a (WotLK, interface 30300, Lua 5.1), tested on Warmane.

Opulent Casting Bars replaces the player cast bar with highly visual bars: every magic school gets its own textures, particles and animations (fire, frost, arcane, shadow, holy, nature and many more).

## Credits

Opulent Casting Bars was made for retail WoW by its original author. All the artwork, themes and the original code are theirs. This repository only adapts the addon so it runs on the 3.3.5a client.

## What the port changes

- The retail mask textures (`CreateMaskTexture` / `AddMaskTexture`) do not exist in 3.3.5a. They are emulated by resizing each texture and adjusting its texture coordinates, which gives the same left-to-right reveal. A few shaped masks (Arcane fill, Void vortex, Engrenages icon, Water line) show the full texture instead.
- `C_Timer`, `C_Spell`, `SetColorTexture`, `SetShown`, `BackdropTemplate` and the retail settings panel have 3.3.5a fallbacks.
- Cast info uses the 3.3.5a return values of `UnitCastingInfo` / `UnitChannelInfo`. The spell ID comes from `GetSpellLink`, and the spell school is learned from the combat log.
- Ships the 3.3.5 version of LibSharedMedia-3.0 so it does not replace the one other addons use.

## Installation

1. Copy the `OpulentCastingBars` folder into `World of Warcraft\Interface\AddOns`.
2. Restart the game (or log in) and enable the addon in the AddOns list.

## Commands

- `/ocb`: open the options
- `/ocb test [school] [seconds]`: preview a cast, for example `/ocb test fire 5`
- `/ocb stop`: stop the current preview
- `/ocb lock` / `/ocb unlock`: lock or unlock the bar
- `/ocb schools`: list the available schools
- `/ocb help`: show the command list
