AimeriBridge = AimeriBridge or {}
AimeriBridge.ServerAdapters = AimeriBridge.ServerAdapters or {}
AimeriBridge.ServerAdapters.qbcore = {}

local function core() return exports['qb-core']:GetCoreObject() end
local function player(identifier)
    if type(identifier) == 'number' then return core().Functions.GetPlayer(identifier) end
    return core().Functions.GetPlayerByCitizenId(identifier)
end

AimeriBridge.ServerAdapters.qbcore = {
    GetPlayer = function(source) return core().Functions.GetPlayer(source) end,
    GetPlayerByCitizenId = function(citizenid) return core().Functions.GetPlayerByCitizenId(citizenid) end,
    GetOfflinePlayer = function(citizenid) return core().Functions.GetOfflinePlayerByCitizenId(citizenid) end,
    GetPlayers = function() return core().Functions.GetQBPlayers() end,
    GetJobs = function() return core().Shared.Jobs or {} end,
    GetGangs = function() return core().Shared.Gangs or {} end,
    GetGroups = function(source)
        local c = core()
        if c.Functions.GetPermission then
            local group = c.Functions.GetPermission(source)
            if type(group) == 'table' then return group end
            if type(group) == 'string' then return { [group] = 1 } end
        end
        return {}
    end,
    SetJob = function(identifier, job, grade) local p = player(identifier); return p and p.Functions.SetJob(job, grade) or false end,
    SetGang = function(identifier, gang, grade) local p = player(identifier); return p and p.Functions.SetGang(gang, grade) or false end,
    SetDuty = function(identifier, duty) local p = player(identifier); return p and p.Functions.SetJobDuty(duty) or false end,
    GetMoney = function(identifier, account) local p = player(identifier); return p and p.Functions.GetMoney(account) or false end,
    AddMoney = function(identifier, account, amount, reason) local p = player(identifier); return p and p.Functions.AddMoney(account, amount, reason) or false end,
    RemoveMoney = function(identifier, account, amount, reason) local p = player(identifier); return p and p.Functions.RemoveMoney(account, amount, reason) or false end,
    SetMoney = function(identifier, account, amount, reason) local p = player(identifier); return p and p.Functions.SetMoney(account, amount, reason) or false end,
    GetMetadata = function(identifier, key) local p = player(identifier); return p and p.Functions.GetMetaData(key) or nil end,
    SetMetadata = function(identifier, key, value) local p = player(identifier); if not p then return false end; p.Functions.SetMetaData(key, value); return true end,
    SetPlayerData = function(identifier, key, value) local p = player(identifier); if not p then return false end; p.PlayerData[key] = value; p.Functions.UpdatePlayerData(); return true end,
    HasPermission = function(source, permission) return core().Functions.HasPermission(source, permission) or IsPlayerAceAllowed(source, permission) end,
    Notify = function(source, message, kind, duration) TriggerClientEvent('QBCore:Notify', source, message, kind or 'primary', duration) end
}
