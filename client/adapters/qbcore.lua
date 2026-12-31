AimeriBridge = AimeriBridge or {}
AimeriBridge.ClientAdapters = AimeriBridge.ClientAdapters or {}
AimeriBridge.ClientAdapters.qbcore = {
    GetPlayerData = function()
        if not AimeriBridge.Utils.ResourceStarted('qb-core') then return {} end
        local core = exports['qb-core']:GetCoreObject()
        return core.Functions.GetPlayerData() or {}
    end,
    Notify = function(message, kind, duration)
        local core = exports['qb-core']:GetCoreObject()
        core.Functions.Notify(message, kind or 'primary', duration or AimeriBridge.Config.Defaults.NotifyDuration)
    end
}
