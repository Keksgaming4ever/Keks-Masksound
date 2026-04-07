-- 1. Wir erstellen unseren eigenen Audio-Filter (Submix) direkt in FiveM
local maskSubmix = CreateAudioSubmix("MaskVoice")
SetAudioSubmixEffectRadioFx(maskSubmix, 0)
SetAudioSubmixEffectParamInt(maskSubmix, 0, `default`, 1)
-- Diese Frequenzen sorgen für den "dumpfen" Masken-Sound (Lowpass)
SetAudioSubmixEffectParamFloat(maskSubmix, 0, `freq_low`, 100.0)
SetAudioSubmixEffectParamFloat(maskSubmix, 0, `freq_hi`, 1000.0) 
AddAudioSubmixOutput(maskSubmix, 0)

-- 2. Unser Loop, der prüft, ob WIR eine Maske tragen
local currentMask = -1

CreateThread(function()
    while true do
        local ped = PlayerPedId()
        local maskId = GetPedDrawableVariation(ped, 1)
        
        if maskId ~= currentMask then
            currentMask = maskId
            
            -- Wir teilen dem Server mit, ob wir eine Maske tragen oder nicht
            if Config.MaskEffects[maskId] then
                LocalPlayer.state:set('wearing_mask', true, true)
                if Config.Debug then
                    print("^2[VoiceMask]^7 Maske " .. maskId .. " erkannt. Sende Status an andere Spieler.")
                end
            else
                LocalPlayer.state:set('wearing_mask', false, true)
                if Config.Debug then
                    print("^1[VoiceMask]^7 Keine Maske. Status normal.")
                end
            end
        end
        
        Wait(Config.CheckInterval or 1000)
    end
end)

-- 3. Dieser Teil lauscht auf ALLE Spieler. 
-- Wenn ein anderer Spieler eine Maske aufsetzt, legen wir den Filter auf SEINE Stimme.
AddStateBagChangeHandler('wearing_mask', nil, function(bagName, key, value, _reserved, replicated)
    -- Herausfinden, welcher Spieler den Status geändert hat
    local playerId = GetPlayerFromStateBagName(bagName)
    
    -- Wenn es kein gültiger Spieler ist, abbrechen
    if playerId == 0 then return end 
    
    local serverId = GetPlayerServerId(playerId)

    if value == true then
        -- Maske ist auf -> Filter auf die Stimme dieses Spielers anwenden
        MumbleSetSubmixForServerId(serverId, maskSubmix)
    else
        -- Maske ist ab -> Filter entfernen (-1 setzt die Stimme auf normal)
        MumbleSetSubmixForServerId(serverId, -1)
    end
end)