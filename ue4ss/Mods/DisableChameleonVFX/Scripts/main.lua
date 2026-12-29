--[[
    Disable Chameleon VFX (Updated for 2026)  -  Version 1.1  - Oblivion Remastered  -  UE4SS Lua mod

    When the player has the Chameleon effect from the Ring of Khajiit, or armor enchanted with a Chameleon Sigil Stone,
    the game applies an invisibility visual effect to the player.
    This mod removes the Chameleon visual effect from the player character.
    Chameleon stat bonuses are still applied.
    May not work with spells or potions that apply Chameleon.

    HOW IT WORKS:

    When the game loads, the mod turns off `bCanSwitchMaterial` on the Chameleon effect (`BP_effectChameleon`).
    This stops the game from swapping in the see-through materials.

    When Chameleon starts on the player, the engine puts a dithering effect on the player's meshes.
    The mod hooks `OnStatusEffectStart` to find the player, then calls the engine's own
    `SetDitherOnCharacterVisibleComponents(player, false, 0)` every 100 ms.
    Calling it only once left the character invisible after camera switches.

    NOTE: Remove other Chameleon VFX mods first, including leftover .pak/.ucas/.utoc files in
    Content/Paks/~mods. A leftover one stopped this mod from detecting Chameleon.
]]

local EFFECT_STARTS    = "/Game/Dev/PairingActors/BPC_StatusEffect.BPC_StatusEffect_C:OnStatusEffectStart"
local CHAMELEON_EFFECT = "/Game/Forms/miscellaneous/effectshader/particularcases/BP_effectChameleon.Default__BP_effectChameleon_C"
local REFRESH_MS       = 100   -- how often the dithering is cleared

-- Set when Chameleon starts on the player
local chameleonPlayer = nil

local function ClearDithering()
    if chameleonPlayer and chameleonPlayer:IsValid() then
        chameleonPlayer.CharacterFadeInOutComponent:SetDitherOnCharacterVisibleComponents(chameleonPlayer, false, 0.0)
    end
end

-- If the effect belongs to the player and is Chameleon, remember the player and clear the dithering.
local function RememberPlayer(effect)
    if effect.IsPlayerCharacter and effect.Form:GetFName():ToString():find("Chameleon") then
        chameleonPlayer = effect.PawnOwner
        ClearDithering()
    end
end

-- Runs each time a status effect starts on any character.
local function OnEffectStart(self)
    local effect = self:get()
    ExecuteInGameThread(function()
        pcall(RememberPlayer, effect)
    end)
end

-- Errors if the game has not loaded the Chameleon effect yet, so the loop below tries again.
local function TurnOffMaterials()
    local chameleon = StaticFindObject(CHAMELEON_EFFECT)
    assert(chameleon:IsValid())
    chameleon.bCanSwitchMaterial = false
end

-- Attach the hook and turn off the materials, trying once a second until both work.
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

-- Keep the dithering off for the rest of the session once Chameleon has started.
LoopAsync(REFRESH_MS, function()
    if chameleonPlayer then
        ExecuteInGameThread(function()
            pcall(ClearDithering)
        end)
    end
    return false
end)

print("[Disable Chameleon VFX] Loaded. Version 1.1\n")
