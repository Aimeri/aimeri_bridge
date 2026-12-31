AimeriBridge.Callbacks = {}

function AimeriBridge.RegisterCallback(name, callback)
    assert(type(name) == 'string' and type(callback) == 'function', 'RegisterCallback expects name and function')
    lib.callback.register(name, function(source, ...)
        local deferred = promise.new()
        callback(source, function(...) deferred:resolve(table.pack(...)) end, ...)
        local values = Citizen.Await(deferred)
        return table.unpack(values, 1, values.n)
    end)
    return true
end

function AimeriBridge.TriggerClientCallback(name, source, callback, ...)
    assert(type(callback) == 'function', 'TriggerClientCallback expects a callback function')
    lib.callback(name, source, callback, ...)
end

exports('RegisterCallback', AimeriBridge.RegisterCallback)
exports('TriggerClientCallback', AimeriBridge.TriggerClientCallback)
