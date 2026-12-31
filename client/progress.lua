function AimeriBridge.Progress(options)
    options = options or {}
    local duration = tonumber(options.duration) or 1000
    local label = options.label or 'Please wait...'
    local canCancel = options.canCancel
    if canCancel == nil then canCancel = AimeriBridge.Config.Defaults.ProgressCanCancel end
    if (AimeriBridge.State.progressbar or AimeriBridge.Config.Progressbar) == 'ox_lib' and AimeriBridge.Utils.ResourceStarted('ox_lib') then
        return lib.progressBar({
            duration = duration, label = label, useWhileDead = options.useWhileDead or false,
            canCancel = canCancel, disable = options.disable or { move = false, car = false, combat = true },
            anim = options.anim, prop = options.prop
        })
    end
    if (AimeriBridge.State.progressbar or AimeriBridge.Config.Progressbar) == 'framework' and AimeriBridge.State.framework == 'qbcore' then
        local p = promise.new()
        local core = exports['qb-core']:GetCoreObject()
        core.Functions.Progressbar(options.name or 'aimeri_progress', label, duration, false, canCancel,
            options.disable or {}, options.anim or {}, options.prop or {}, {}, function() p:resolve(true) end,
            function() p:resolve(false) end)
        return Citizen.Await(p)
    end
    AimeriBridge.Utils.Warn('No progress provider available; progress skipped.')
    Wait(duration)
    return true
end

exports('Progress', AimeriBridge.Progress)
