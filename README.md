# Disable Chameleon VFX

<img src="banner.png" alt="Disable Chameleon VFX banner" width="50%">

**Oblivion Remastered · UE4SS Lua mod · Version 1.1**

When the player has the Chameleon effect (from the Ring of Khajiit, or armor enchanted with a Chameleon Sigil Stone),
the game applies an invisibility visual effect to the player.
This mod removes the Chameleon visual effect from the player character.
Chameleon stat bonuses are still applied.
May not work with spells or potions that apply Chameleon.

## Requirements

- [UE4SS for Oblivion Remastered](https://www.nexusmods.com/oblivionremastered/mods/32)
  - Tested with the "UE4SS stable" file (3.0.1) and with UE4SS v4.0.0.

## Install

1. Install UE4SS (link above).
2. Open your game folder:
   `Oblivion Remastered\OblivionRemastered\Binaries\Win64\`
3. Drag the `ue4ss` folder from this download into it.

## Uninstall

Delete the `DisableChameleonVFX` folder from `ue4ss\Mods\`.

## How it works

When the game loads, the mod turns off `bCanSwitchMaterial` on the Chameleon effect (`BP_effectChameleon`).
This stops the game from swapping in the see-through materials.

When Chameleon starts on the player, the engine puts a dithering effect on the player's meshes.
The mod hooks `OnStatusEffectStart` to find the player, then calls the engine's own
`SetDitherOnCharacterVisibleComponents(player, false, 0)` every 100 ms, which keeps the dithering off.

## Credits

Made by Alex ([github.com/alex-cortina](https://github.com/alex-cortina)).\
AI (Claude) assisted with reverse engineering and code.\
I designed, tested, and reviewed every line.\
AnneZiety ([github.com/AnneZiety](https://github.com/AnneZiety)) contributed the version 1.1 fix, with help from Claude.

If this mod helped you, you can [buy me a coffee](https://buymeacoffee.com/alexcortina).
