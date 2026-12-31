function AimeriBridge.GetPlayerData()
    if not AimeriBridge.Client then return {} end
    return AimeriBridge.Client.GetPlayerData() or {}
end

function AimeriBridge.GetJob()
    local data = AimeriBridge.GetPlayerData()
    return data.job or nil
end

function AimeriBridge.GetGang()
    local data = AimeriBridge.GetPlayerData()
    return data.gang or nil
end

function AimeriBridge.GetCitizenId()
    local data = AimeriBridge.GetPlayerData()
    return data.citizenid
end

function AimeriBridge.IsLoggedIn()
    local data = AimeriBridge.GetPlayerData()
    return data and data.citizenid ~= nil
end

function AimeriBridge.IsOnDuty()
    local job = AimeriBridge.GetJob()
    return job and job.onduty == true or false
end

exports('GetPlayerData', AimeriBridge.GetPlayerData)
exports('GetJob', AimeriBridge.GetJob)
exports('GetGang', AimeriBridge.GetGang)
exports('GetCitizenId', AimeriBridge.GetCitizenId)
exports('IsLoggedIn', AimeriBridge.IsLoggedIn)
exports('IsOnDuty', AimeriBridge.IsOnDuty)
