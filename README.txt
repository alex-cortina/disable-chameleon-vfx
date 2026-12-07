Chameleon Invisibility Effect Removal (Updated for 2026)  -  Version 1.0  - Oblivion Remastered  -  UE4SS Lua mod

When the player has the Chameleon effect from Ring of Khajiit, spells, potions, 
the game applies an invisibility visual effect to the player.
This mod removes the Chameleon visual effect from the player character.
Chameleon stat bonuses are still applied.

!!!! Requirements !!!!

- UE4SS for Oblivion Remastered: https://www.nexusmods.com/oblivionremastered/mods/32
  Tested with the "UE4SS stable" file (3.0.1) and with UE4SS v4.0.0.

INSTALL

1. Install UE4SS (link above).
2. Open your game folder:
   Oblivion Remastered\OblivionRemastered\Binaries\Win64\
3. Drag the "ue4ss" folder from this download into it.

UNINSTALL

Delete the `ChameleonInvisibilityEffectRemoval` folder from `ue4ss\Mods\`.

HOW IT WORKS

When Chameleon starts, the engine puts a dither (dot) effect on the player's meshes.
The mod hooks `OnStatusEffectStart`. If the effect is the player's Chameleon, it calls the engine's own
`SetDitherOnCharacterVisibleComponents(player, false, 0)` once, which turns the dots off.
It also turns off bCanSwitchMaterial in the Chameleon settings, so the game (or another
mod) never swaps in the see-through materials.

Works together with "Invisibility and Chameleon Visuals Fix" (StatusEffectFix).

CREDITS

Made by Alex (https://github.com/alex-cortina).
Claude (AI) assisted with reverse engineering and code;
I designed, tested, and reviewed every line.

If this mod helped you, you can buy me a coffee: https://buymeacoffee.com/alexcortina
