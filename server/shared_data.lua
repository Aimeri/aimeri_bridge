function AimeriBridge.GetSharedData()
    local jobs, gangs = AimeriBridge.GetJobs(), AimeriBridge.GetGangs()
    local vehicles, items = {}, {}
    if AimeriBridge.State.framework == 'qbox' then
        local ok, result = pcall(function() return exports.qbx_core:GetVehiclesByName() end); if ok then vehicles = result or {} end
    else
        local core = exports['qb-core']:GetCoreObject(); vehicles = core.Shared.Vehicles or {}; items = core.Shared.Items or {}
    end
    if AimeriBridge.State.inventory == 'ox_inventory' then
        local ok, result = pcall(function() return exports.ox_inventory:Items() end); if ok then items = result or {} end
    end
    return { jobs = jobs, gangs = gangs, vehicles = vehicles, items = items }
end
exports('GetSharedData', AimeriBridge.GetSharedData)
