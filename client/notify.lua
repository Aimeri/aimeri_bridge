function AimeriBridge.Notify(message, kind, duration, title)
    if type(message) == 'table' then
        local options = message
        message, kind, duration, title = options.description or options.message, options.type, options.duration, options.title
    end
    if not message then return false end
    duration = duration or AimeriBridge.Config.Defaults.NotifyDuration
    local mode = AimeriBridge.State.notify or AimeriBridge.Config.Notify
    if mode == 'ox_lib' and AimeriBridge.Utils.ResourceStarted('ox_lib') then
        lib.notify({ title = title, description = tostring(message), type = kind or 'inform', duration = duration })
        return true
    end
    if AimeriBridge.Client and AimeriBridge.Client.Notify then
        AimeriBridge.Client.Notify(tostring(message), kind, duration)
        return true
    end
    AimeriBridge.Utils.Warn('No notification provider available.')
    return false
end

exports('Notify', AimeriBridge.Notify)
