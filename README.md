# Disable Chameleon VFX

<img src="banner.png" alt="Disable Chameleon VFX banner" width="50%">

**Oblivion Remastered · UE4SS Lua mod · Version 1.1**

When any character (the player, a companion, or an NPC) has the Chameleon effect (from the Ring of Khajiit, or armor enchanted with a Chameleon Sigil Stone),
the game applies an invisibility visual effect to that character.
This mod removes the Chameleon visual effect from all characters.
Enemies who use Chameleon are visible too.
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

When Chameleon starts on a character, the engine puts a dithering effect on that character's meshes.
The mod hooks `OnStatusEffectStart` and calls the engine's own
`SetDitherOnCharacterVisibleComponents(character, false, 0)` once, which turns the dithering off.

## Credits

Made by Alex ([github.com/alex-cortina](https://github.com/alex-cortina)).\
AI (Claude) assisted with reverse engineering and code.\
I designed, tested, and reviewed every line.

If this mod helped you, you can [buy me a coffee](https://buymeacoffee.com/alexcortina).
