--[[
    Disable Chameleon VFX (Updated for 2026)  -  Version 1.1  - Oblivion Remastered  -  UE4SS Lua mod

    When any character (the player, a companion, or an NPC) has the Chameleon effect from the Ring of Khajiit, or armor enchanted with a Chameleon Sigil Stone,
    the game applies an invisibility visual effect to that character.
    This mod removes the Chameleon visual effect from all characters.
    Enemies who use Chameleon are visible too.
    Chameleon stat bonuses are still applied.
    May not work with spells or potions that apply Chameleon.

    HOW IT WORKS:

    When the game loads, the mod turns off `bCanSwitchMaterial` on the Chameleon effect (`BP_effectChameleon`).
    This stops the game from swapping in the see-through materials.

    When Chameleon starts on a character, the engine puts a dithering effect on that character's meshes.
    The mod hooks `OnStatusEffectStart` and calls the engine's own
    `SetDitherOnCharacterVisibleComponents(character, false, 0)` once, which turns the dithering off.
]]

local EFFECT_STARTS      = "/Game/Dev/PairingActors/BPC_StatusEffect.BPC_StatusEffect_C:OnStatusEffectStart"
local CHAMELEON_EFFECT   = "/Game/Forms/miscellaneous/effectshader/particularcases/BP_effectChameleon.Default__BP_effectChameleon_C"

-- This function checks if the effect is Chameleon.
-- If so, it removes the dithering from that character's visible components
-- (the player, a companion, or any other character).
local function RemoveDithering(effect)
    if effect.Form:GetFName():ToString():find("Chameleon") then
        local character = effect.PawnOwner
        character.CharacterFadeInOutComponent:SetDitherOnCharacterVisibleComponents(character, false, 0.0)
    end
end

-- This function runs each time a status effect starts on any character.
-- It waits for the game's next update, so the engine has finished adding the dithering,
-- then runs RemoveDithering. pcall skips any error.
local function OnEffectStart(self)
    local effect = self:get()
    ExecuteInGameThread(function() 
        pcall(RemoveDithering, effect) 
    end)
end

-- This function turns off the see-through materials on the Chameleon effect.
-- It errors if the game has not loaded the Chameleon effect yet; pcall below catches that.
local function TurnOffMaterials()
    local chameleon = StaticFindObject(CHAMELEON_EFFECT)
    assert(chameleon:IsValid())   -- not loaded yet: stop here with an error, so we try again
    chameleon.bCanSwitchMaterial = false
end

-- This loop attaches our hook and turns off the materials.
-- The game loads both a little after start, so we try once a second.
-- When both work, the loop stops.
local hooked = false
local materialsOff = false

LoopAsync(1000, function()
    ExecuteInGameThread(function()
        if not hooked then
            hooked = pcall(RegisterHook, EFFECT_STARTS, OnEffectStart)
        end
        if not materialsOff then
            materialsOff = pcall(TurnOffMaterials)
        end
    end)
    return hooked and materialsOff
end)

print("[Disable Chameleon VFX] Loaded. Version 1.1\n")