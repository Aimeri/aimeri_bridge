AimeriBridge = AimeriBridge or {}
AimeriBridge.ClientAdapters = AimeriBridge.ClientAdapters or {}
AimeriBridge.ClientAdapters.qbox = {
    GetPlayerData = function()
        if not AimeriBridge.Utils.ResourceStarted('qbx_core') then return {} end
        return exports.qbx_core:GetPlayerData() or {}
    end,
    Notify = function(message, kind, duration)
        exports.qbx_core:Notify(message, kind or 'inform', duration or AimeriBridge.Config.Defaults.NotifyDuration)
    end
}
