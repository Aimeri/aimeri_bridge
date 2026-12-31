local function detect(name, candidates)
    local value, source = AimeriBridge.Utils.DetectResource(AimeriBridge.Config[name], candidates, name)
    AimeriBridge.State[string.lower(name)] = value
    AimeriBridge.State.detected[name] = source
    return value
end

CreateThread(function()
    local framework, frameworkSource
    for _ = 1, 100 do
        framework, frameworkSource = AimeriBridge.Utils.DetectFramework()
        if framework then
            local resource = framework == 'qbox' and 'qbx_core' or 'qb-core'
            if AimeriBridge.Utils.ResourceStarted(resource) then break end
            framework = nil
        end
        Wait(250)
    end
    if not framework then
        AimeriBridge.Utils.Error('Unable to detect a started supported framework (qbx_core or qb-core) within 25 seconds. Set Framework explicitly if needed.')
        return
    end
    local adapter = AimeriBridge.ServerAdapters[framework]
    if not adapter then AimeriBridge.Utils.Error(('Unsupported server framework "%s".'):format(framework)); return end
    AimeriBridge.Server = adapter
    AimeriBridge.State.framework = framework
    AimeriBridge.State.detected.Framework = frameworkSource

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
    print(('^2[aimeri_bridge]^7 v%s initialized | framework=%s (%s) inventory=%s target=%s notify=%s progress=%s'):format(AimeriBridge.Version, framework, frameworkSource, AimeriBridge.State.inventory, AimeriBridge.State.target, AimeriBridge.State.notify, AimeriBridge.State.progressbar))
    TriggerEvent('aimeri_bridge:server:ready', AimeriBridge.GetStatus())
end)

AddEventHandler('onResourceStart', function(resource)
    if resource == GetCurrentResourceName() then return end
    AimeriBridge.Utils.Debug('Resource started: %s', resource)
end)
exports('GetStatus', AimeriBridge.GetStatus)
