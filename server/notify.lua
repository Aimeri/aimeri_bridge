function AimeriBridge.Notify(source, message, kind, duration, title)
    if not source or tonumber(source) == 0 then
        print(('[aimeri_bridge] %s'):format(tostring(message)))
        return true
    end
    duration = duration or AimeriBridge.Config.Defaults.NotifyDuration
    if (AimeriBridge.State.notify or AimeriBridge.Config.Notify) == 'ox_lib' and AimeriBridge.Utils.ResourceStarted('ox_lib') then
        TriggerClientEvent('ox_lib:notify', source, { title = title, description = tostring(message), type = kind or 'inform', duration = duration })
        return true
    end
    if AimeriBridge.Server and AimeriBridge.Server.Notify then
        AimeriBridge.Server.Notify(source, tostring(message), kind, duration)
        return true
    end
    AimeriBridge.Utils.Warn('No server notification provider available.')
    return false
end

exports('Notify', AimeriBridge.Notify)
