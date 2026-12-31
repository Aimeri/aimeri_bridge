function AimeriBridge.GetMetadata(identifier, key) return AimeriBridge.Server.GetMetadata(identifier, key) end
function AimeriBridge.SetMetadata(identifier, key, value)
    if type(key) ~= 'string' or key == '' then return false end
    return AimeriBridge.Server.SetMetadata(identifier, key, value) == true
end
function AimeriBridge.UpdateMetadata(identifier, key, callback)
    if type(callback) ~= 'function' then return false end
    local current = AimeriBridge.GetMetadata(identifier, key)
    local ok, value = pcall(callback, current)
    if not ok then AimeriBridge.Utils.Error(('UpdateMetadata callback failed: %s'):format(value)); return false end
    return AimeriBridge.SetMetadata(identifier, key, value)
end
function AimeriBridge.AddMetadata(identifier, key, amount)
    amount = tonumber(amount); if not amount then return false end
    return AimeriBridge.UpdateMetadata(identifier, key, function(current) return (tonumber(current) or 0) + amount end)
end
exports('GetMetadata', AimeriBridge.GetMetadata); exports('SetMetadata', AimeriBridge.SetMetadata); exports('UpdateMetadata', AimeriBridge.UpdateMetadata); exports('AddMetadata', AimeriBridge.AddMetadata)
