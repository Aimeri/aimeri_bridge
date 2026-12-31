AimeriBridge = AimeriBridge or {}
AimeriBridge.Version = '1.0.1'
AimeriBridge.Config = AimeriBridgeConfig
AimeriBridge.State = { ready = false, framework = nil, inventory = nil, target = nil, detected = {} }
AimeriBridge.Utils = {}

function AimeriBridge.Utils.Debug(message, ...)
    if not AimeriBridgeConfig.Debug then return end
    print(('^5[aimeri_bridge]^7 '..tostring(message)):format(...))
end

function AimeriBridge.Utils.Warn(message)
    print(('^3[aimeri_bridge] WARNING:^7 %s'):format(tostring(message)))
end

function AimeriBridge.Utils.Error(message)
    print(('^1[aimeri_bridge] ERROR:^7 %s'):format(tostring(message)))
end

function AimeriBridge.Utils.ResourceStarted(name)
    return type(name) == 'string' and GetResourceState(name) == 'started'
end

function AimeriBridge.Utils.ValidNumber(value)
    return type(value) == 'number' and value == value and value ~= math.huge and value ~= -math.huge
end

function AimeriBridge.Utils.SafeCall(label, callback, ...)
    local args = { ... }
    local ok, a, b, c = pcall(function() return callback(table.unpack(args)) end)
    if not ok then AimeriBridge.Utils.Error(('%s failed: %s'):format(label, tostring(a))); return false, a end
    return a, b, c
end

function AimeriBridge.Utils.NormalizeGrade(grade)
    if type(grade) == 'table' then return tonumber(grade.level or grade.grade) or 0 end
    return tonumber(grade) or 0
end


function AimeriBridge.Utils.DetectResource(setting, candidates, label)
    local configured = setting
    if configured and configured ~= 'auto' then
        if configured ~= 'none' and configured ~= 'framework' and configured ~= 'ox_lib' and not AimeriBridge.Utils.ResourceStarted(configured) then
            AimeriBridge.Utils.Warn(('Configured %s provider "%s" is not started.'):format(label or 'integration', configured))
        end
        return configured or 'none', 'configured'
    end
    for _, resource in ipairs(candidates or {}) do
        if AimeriBridge.Utils.ResourceStarted(resource) then return resource, 'detected' end
    end
    return 'none', 'unavailable'
end

function AimeriBridge.Utils.DetectFramework()
    local configured = string.lower(tostring(AimeriBridge.Config.Framework or 'auto'))
    if configured ~= 'auto' then return configured, 'configured' end
    -- Prefer QBOX when both resources expose compatibility layers.
    if AimeriBridge.Utils.ResourceStarted('qbx_core') then return 'qbox', 'detected' end
    if AimeriBridge.Utils.ResourceStarted('qb-core') then return 'qbcore', 'detected' end
    return nil, 'unavailable'
end
