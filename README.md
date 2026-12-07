# Disable Chameleon Visual Effect

**Oblivion Remastered · UE4SS Lua mod · Version 1.0**

When the player has the Chameleon effect (from the Ring of Khajiit, spells, or potions),
the game applies an invisibility visual effect to the player.
This mod removes the Chameleon visual effect from the player character.
Chameleon stat bonuses are still applied.

## Requirements

- [UE4SS for Oblivion Remastered](https://www.nexusmods.com/oblivionremastered/mods/32)
  - Tested with the "UE4SS stable" file (3.0.1) and with UE4SS v4.0.0.

## Install

1. Install UE4SS (link above).
2. Open your game folder:
   `Oblivion Remastered\OblivionRemastered\Binaries\Win64\`
3. Drag the `ue4ss` folder from this download into it.

## Uninstall

Delete the `DisableChameleonVisualEffect` folder from `ue4ss\Mods\`.

## How it works

When Chameleon starts, the engine puts a dither (dot) effect on the player's meshes.
The mod hooks `OnStatusEffectStart`. If the effect is the player's Chameleon, it calls the engine's own
`SetDitherOnCharacterVisibleComponents(player, false, 0)` once, which turns the dots off.

It also turns off `bCanSwitchMaterial` in the Chameleon settings, so the game (or another
mod) never swaps in the see-through materials.

Works together with "Invisibility and Chameleon Visuals Fix" (StatusEffectFix).

## Credits

Made by Alex ([github.com/alex-cortina](https://github.com/alex-cortina)).\
Claude (AI) assisted with reverse engineering and code.\
I designed, tested, and reviewed every line.

If this mod helped you, you can [buy me a coffee](https://buymeacoffee.com/alexcortina).
