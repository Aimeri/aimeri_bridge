CreateThread(function()
    local framework, frameworkSource
    for _ = 1, 100 do
        framework, frameworkSource = AimeriBridge.Utils.DetectFramework()
        if framework then
            local required = framework == 'qbox' and 'qbx_core' or 'qb-core'
            if AimeriBridge.Utils.ResourceStarted(required) then break end
            framework = nil
        end
        Wait(250)
    end
    if not framework then
        AimeriBridge.Utils.Error('Unable to detect a started supported client framework (qbx_core or qb-core) within 25 seconds.')
        return
    end
    local adapter = AimeriBridge.ClientAdapters[framework]
    if not adapter then AimeriBridge.Utils.Error(('Unsupported client framework "%s".'):format(framework)); return end
    AimeriBridge.Client = adapter
    AimeriBridge.State.framework = framework
    AimeriBridge.State.detected.Framework = frameworkSource

    local function detect(name, candidates)
        local value, source = AimeriBridge.Utils.DetectResource(AimeriBridge.Config[name], candidates, name)
        AimeriBridge.State[string.lower(name)] = value
        AimeriBridge.State.detected[name] = source
    end
    detect('Inventory', { 'ox_inventory', 'qb-inventory' })
    detect('Target', { 'ox_target', 'qb-target' })
    detect('Notify', { 'ox_lib' })
    if AimeriBridge.State.notify == 'none' then AimeriBridge.State.notify = 'framework' end
    detect('Progressbar', { 'ox_lib' })
    if AimeriBridge.State.progressbar == 'none' then AimeriBridge.State.progressbar = 'framework' end
    detect('Database', { 'oxmysql' })
    detect('Menu', { 'ox_lib', 'qb-menu' })
    detect('Input', { 'ox_lib', 'qb-input' })
    detect('TextUI', { 'ox_lib' })
    if AimeriBridge.State.textui == 'none' then AimeriBridge.State.textui = 'framework' end

    AimeriBridge.State.ready = true
    AimeriBridge.Utils.Debug('Client adapter ready: %s (%s)', framework, frameworkSource)
    TriggerEvent('aimeri_bridge:client:ready', AimeriBridge.GetStatus())
    if AimeriBridge.IsLoggedIn and AimeriBridge.IsLoggedIn() then TriggerEvent('aimeri_bridge:client:playerLoaded', AimeriBridge.GetPlayerData()) end
end)
exports('GetStatus', AimeriBridge.GetStatus)
AddEventHandler('QBCore:Client:OnPlayerLoaded', function() TriggerEvent('aimeri_bridge:client:playerLoaded', AimeriBridge.GetPlayerData()) end)
AddEventHandler('QBCore:Client:OnPlayerUnload', function() TriggerEvent('aimeri_bridge:client:playerUnloaded') end)
