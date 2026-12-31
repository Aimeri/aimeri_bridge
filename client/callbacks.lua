function AimeriBridge.RegisterCallback(name, callback)
    assert(type(name) == 'string' and type(callback) == 'function', 'RegisterCallback expects name and function')
    lib.callback.register(name, callback)
    return true
end

function AimeriBridge.TriggerServerCallback(name, ...)
    return lib.callback.await(name, false, ...)
end

exports('RegisterCallback', AimeriBridge.RegisterCallback)
exports('TriggerServerCallback', AimeriBridge.TriggerServerCallback)
