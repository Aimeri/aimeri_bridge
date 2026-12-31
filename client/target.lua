local function normalizeOptions(options, provider)
    local result = {}
    for _, option in ipairs(options or {}) do
        local entry = {}
        for key, value in pairs(option) do entry[key] = value end
        entry.name = entry.name or entry.event or entry.label
        entry.label = entry.label or entry.name
        entry.icon = entry.icon or 'fa-solid fa-circle'
        entry.distance = entry.distance or AimeriBridge.Config.TargetOptions.Distance
        if provider == 'ox_target' then
            -- Preserve advanced ox_target fields (groups, items, bones, offsets, canInteract, etc.).
            entry.onSelect = entry.onSelect or (entry.action and function(data) return entry.action(data.entity, data.distance, data) end)
        else
            -- qb-target uses action rather than ox_target's onSelect callback.
            local onSelect = option.onSelect
            entry.action = entry.action or (onSelect and function(entity, distance, data) return onSelect({ entity = entity, distance = distance, data = data }) end)
            if entry.serverEvent then entry.type = 'server'; entry.event = entry.serverEvent end
            if entry.event and not entry.type then entry.type = 'client' end
            entry.serverEvent = nil
            entry.onSelect = nil
        end
        result[#result + 1] = entry
    end
    return result
end

function AimeriBridge.AddEntityTarget(entity, options, distance)
    local provider = (AimeriBridge.State.target or AimeriBridge.Config.Target)
    if provider == 'ox_target' and AimeriBridge.Utils.ResourceStarted('ox_target') then
        exports.ox_target:addLocalEntity(entity, normalizeOptions(options, provider)); return true
    elseif provider == 'qb-target' and AimeriBridge.Utils.ResourceStarted('qb-target') then
        exports['qb-target']:AddTargetEntity(entity, { options = normalizeOptions(options, provider), distance = distance or AimeriBridge.Config.TargetOptions.Distance }); return true
    end
    return false
end

function AimeriBridge.AddModelTarget(models, options, distance)
    local provider = (AimeriBridge.State.target or AimeriBridge.Config.Target)
    if provider == 'ox_target' and AimeriBridge.Utils.ResourceStarted('ox_target') then
        exports.ox_target:addModel(models, normalizeOptions(options, provider)); return true
    elseif provider == 'qb-target' and AimeriBridge.Utils.ResourceStarted('qb-target') then
        exports['qb-target']:AddTargetModel(models, { options = normalizeOptions(options, provider), distance = distance or AimeriBridge.Config.TargetOptions.Distance }); return true
    end
    return false
end

function AimeriBridge.AddBoxZone(name, coords, size, options, zoneOptions)
    local provider = (AimeriBridge.State.target or AimeriBridge.Config.Target); zoneOptions = zoneOptions or {}
    if provider == 'ox_target' and AimeriBridge.Utils.ResourceStarted('ox_target') then
        return exports.ox_target:addBoxZone({ name = name, coords = coords, size = size, rotation = zoneOptions.rotation or 0, debug = zoneOptions.debug or false, options = normalizeOptions(options, provider) })
    elseif provider == 'qb-target' and AimeriBridge.Utils.ResourceStarted('qb-target') then
        local minZ = zoneOptions.minZ or (coords.z - (size.z / 2))
        local maxZ = zoneOptions.maxZ or (coords.z + (size.z / 2))
        return exports['qb-target']:AddBoxZone(name, coords, size.x, size.y, { name = name, heading = zoneOptions.rotation or 0, debugPoly = zoneOptions.debug or false, minZ = minZ, maxZ = maxZ }, { options = normalizeOptions(options, provider), distance = zoneOptions.distance or AimeriBridge.Config.TargetOptions.Distance })
    end
    return nil
end

function AimeriBridge.AddSphereZone(name, coords, radius, options, zoneOptions)
    local provider = (AimeriBridge.State.target or AimeriBridge.Config.Target); zoneOptions = zoneOptions or {}
    if provider == 'ox_target' and AimeriBridge.Utils.ResourceStarted('ox_target') then
        return exports.ox_target:addSphereZone({ name = name, coords = coords, radius = radius, debug = zoneOptions.debug or false, options = normalizeOptions(options, provider) })
    elseif provider == 'qb-target' and AimeriBridge.Utils.ResourceStarted('qb-target') then
        return exports['qb-target']:AddCircleZone(name, coords, radius, { name = name, debugPoly = zoneOptions.debug or false }, { options = normalizeOptions(options, provider), distance = zoneOptions.distance or AimeriBridge.Config.TargetOptions.Distance })
    end
    return nil
end

function AimeriBridge.RemoveZone(id)
    if (AimeriBridge.State.target or AimeriBridge.Config.Target) == 'ox_target' then return exports.ox_target:removeZone(id) end
    if (AimeriBridge.State.target or AimeriBridge.Config.Target) == 'qb-target' then return exports['qb-target']:RemoveZone(id) end
end

exports('AddEntityTarget', AimeriBridge.AddEntityTarget)
exports('AddModelTarget', AimeriBridge.AddModelTarget)
exports('AddBoxZone', AimeriBridge.AddBoxZone)
exports('AddSphereZone', AimeriBridge.AddSphereZone)
exports('RemoveZone', AimeriBridge.RemoveZone)
