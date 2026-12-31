function AimeriBridge.GetJobs() return AimeriBridge.Server and AimeriBridge.Server.GetJobs() or {} end
function AimeriBridge.GetJob(source)
    local data = AimeriBridge.GetPlayerData(source); return data and data.job or nil
end
function AimeriBridge.SetJob(identifier, job, grade)
    if type(job) ~= 'string' or job == '' then return false end
    return AimeriBridge.Server.SetJob(identifier, job, AimeriBridge.Utils.NormalizeGrade(grade)) == true
end
function AimeriBridge.SetJobDuty(identifier, duty) return AimeriBridge.Server.SetDuty(identifier, duty == true) == true end
function AimeriBridge.HasJob(source, job, minGrade)
    local playerData = AimeriBridge.GetPlayerData(source); if not playerData then return false end
    local primary = playerData.job
    local memberships = playerData.jobs or {}
    local function matches(name, grade)
        return (primary and primary.name == name and AimeriBridge.Utils.NormalizeGrade(primary.grade) >= AimeriBridge.Utils.NormalizeGrade(grade))
            or (memberships[name] ~= nil and AimeriBridge.Utils.NormalizeGrade(memberships[name]) >= AimeriBridge.Utils.NormalizeGrade(grade))
    end
    if type(job) == 'table' then
        for name, grade in pairs(job) do if matches(name, grade) then return true end end
        return false
    end
    return matches(job, minGrade) == true
end
function AimeriBridge.IsOnDuty(source) local job = AimeriBridge.GetJob(source); return job and job.onduty == true or false end
exports('GetJobs', AimeriBridge.GetJobs); exports('GetJob', AimeriBridge.GetJob); exports('SetJob', AimeriBridge.SetJob); exports('SetJobDuty', AimeriBridge.SetJobDuty); exports('HasJob', AimeriBridge.HasJob); exports('IsOnDuty', AimeriBridge.IsOnDuty)
