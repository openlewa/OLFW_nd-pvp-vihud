local NDCore = require '@ND_Core.init'

local function pushHud(character)
    if GetResourceState('vi-hud') ~= 'started' then return end

    local player = character or NDCore.getPlayer()
    if player then
        pcall(function()
            exports['vi-hud']:SetMoney(player.cash, player.bank)
        end)
    end

    -- Hunger/Durst are unused on this server.
    pcall(function()
        exports['vi-hud']:SetNeeds(-1, -1)
    end)
end

RegisterNetEvent('ND:characterLoaded', function(character)
    pushHud(character)
end)

RegisterNetEvent('ND:updateMoney', function(cash, bank)
    if GetResourceState('vi-hud') ~= 'started' then return end
    pcall(function()
        exports['vi-hud']:SetMoney(cash, bank)
    end)
end)

AddEventHandler('onResourceStart', function(resource)
    if resource ~= GetCurrentResourceName() and resource ~= 'vi-hud' then return end
    SetTimeout(500, function()
        pushHud()
    end)
end)
