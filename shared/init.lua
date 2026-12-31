AimeriBridge.Framework = AimeriBridge.Framework or {}
AimeriBridge.Integrations = AimeriBridge.Integrations or {}

function AimeriBridge.GetStatus()
    return {
        version = AimeriBridge.Version,
        ready = AimeriBridge.State.ready,
        framework = AimeriBridge.State.framework,
        inventory = AimeriBridge.State.inventory,
        target = AimeriBridge.State.target,
        notify = AimeriBridge.State.notify,
        progressbar = AimeriBridge.State.progressbar,
        database = AimeriBridge.State.database,
        menu = AimeriBridge.State.menu,
        input = AimeriBridge.State.input,
        textui = AimeriBridge.State.textui,
        detected = AimeriBridge.State.detected,
        config = AimeriBridge.Config
    }
end

