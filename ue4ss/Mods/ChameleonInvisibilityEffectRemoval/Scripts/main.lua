--[[
    Chameleon Invisibility Effect Removal (Updated for 2026)  -  Version 1.0  - Oblivion Remastered  -  UE4SS Lua mod

    When the player has the Chameleon effect from Ring of Khajiit, spells, potions,
    the game applies an invisibility visual effect to the player.
    This mod removes the Chameleon visual effect from the player character.
    Chameleon stat bonuses are still applied.


    HOW IT WORKS:

    When Chameleon is applied, the engine places dots on the player's meshes.
    We hook into OnStatusEffectStart(), which runs when any effect starts.
    If Chameleon is being applied to the player, we call SetDitherOnCharacterVisibleComponents() with bDoDither = false and DitherScale = 0.
    This removes the dithering, and in testing also stops the invisibility effect from being applied to the player.
    
]]

local EFFECT_STARTS = "/Game/Dev/PairingActors/BPC_StatusEffect.BPC_StatusEffect_C:OnStatusEffectStart"

-- This function checks if the effect belongs to the player character, and if it is Chameleon.
-- If so, it removes the dithering from the player's visible components.
local function RemoveDots(effect)
    if effect.IsPlayerCharacter and effect.Form:GetFName():ToString():find("Chameleon") then
        local player = effect.PawnOwner
        player.CharacterFadeInOutComponent:SetDitherOnCharacterVisibleComponents(player, false, 0.0)
    end
end

-- This function runs each time a status effect starts on any character.
-- It waits for the game's next update, so the engine has finished adding the dots,
-- then runs RemoveDots. pcall skips any error.
local function OnEffectStart(self)
    local effect = self:get()
    ExecuteInGameThread(function() 
        pcall(RemoveDots, effect) 
    end)
end

-- This loop attaches our hook to OnStatusEffectStart.
-- We try once a second. When it works, hooked becomes true and the loop stops.
local hooked = false

LoopAsync(1000, function()
    ExecuteInGameThread(function()
        if not hooked then
            hooked = pcall(RegisterHook, EFFECT_STARTS, OnEffectStart)
        end
    end)
    return hooked
end)

print("[Chameleon Invisibility Effect Removal] Loaded. Version 1.0\n")