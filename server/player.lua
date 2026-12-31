function AimeriBridge.GetPlayer(source) return AimeriBridge.Server and AimeriBridge.Server.GetPlayer(source) or nil end
function AimeriBridge.GetPlayerByCitizenId(citizenid) return AimeriBridge.Server and AimeriBridge.Server.GetPlayerByCitizenId(citizenid) or nil end
function AimeriBridge.GetOfflinePlayer(citizenid) return AimeriBridge.Server and AimeriBridge.Server.GetOfflinePlayer(citizenid) or nil end
function AimeriBridge.GetPlayers() return AimeriBridge.Server and AimeriBridge.Server.GetPlayers() or {} end

function AimeriBridge.GetPlayerData(source)
    local player = AimeriBridge.GetPlayer(source)
    return player and player.PlayerData or nil
end

function AimeriBridge.GetIdentifier(source)
    local data = AimeriBridge.GetPlayerData(source)
    return data and data.citizenid or nil
end

function AimeriBridge.GetName(source)
    local data = AimeriBridge.GetPlayerData(source)
    if not data then return nil end
    local info = data.charinfo or {}
    local name = ((info.firstname or '') .. ' ' .. (info.lastname or '')):gsub('^%s*(.-)%s*$', '%1')
    return name ~= '' and name or GetPlayerName(source)
end

function AimeriBridge.GetPlayerByIdentifier(identifier)
    if type(identifier) == 'number' then return AimeriBridge.GetPlayer(identifier) end
    return AimeriBridge.GetPlayerByCitizenId(identifier)
end

function AimeriBridge.GetOnlinePlayers()
    local results = {}
    for source, player in pairs(AimeriBridge.GetPlayers()) do
        local data = player.PlayerData or player
        results[#results + 1] = { source = tonumber(source), citizenid = data.citizenid, name = AimeriBridge.GetName(tonumber(source)), job = data.job, gang = data.gang }
    end
    return results
end

function AimeriBridge.GetPlayerSourceByCitizenId(citizenid)
    for source, player in pairs(AimeriBridge.GetPlayers()) do
        local data = player.PlayerData or player
        if data.citizenid == citizenid then return tonumber(source) end
    end
end

exports('GetPlayer', AimeriBridge.GetPlayer)
exports('GetPlayerByCitizenId', AimeriBridge.GetPlayerByCitizenId)
exports('GetOfflinePlayer', AimeriBridge.GetOfflinePlayer)
exports('GetPlayerData', AimeriBridge.GetPlayerData)
exports('GetIdentifier', AimeriBridge.GetIdentifier)
exports('GetName', AimeriBridge.GetName)
exports('GetPlayers', AimeriBridge.GetPlayers)
exports('GetOnlinePlayers', AimeriBridge.GetOnlinePlayers)
exports('GetPlayerSourceByCitizenId', AimeriBridge.GetPlayerSourceByCitizenId)

RegisterNetEvent('QBCore:Server:OnPlayerLoaded', function()
    local src = source
    TriggerEvent('aimeri_bridge:server:playerLoaded', src, AimeriBridge.GetPlayer(src))
end)
AddEventHandler('QBCore:Server:OnPlayerUnload', function(src)
    src = tonumber(src) or source
    TriggerEvent('aimeri_bridge:server:playerUnloaded', src)
end)
