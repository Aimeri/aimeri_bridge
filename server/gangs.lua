function AimeriBridge.GetGangs() return AimeriBridge.Server and AimeriBridge.Server.GetGangs() or {} end
function AimeriBridge.GetGang(source) local data = AimeriBridge.GetPlayerData(source); return data and data.gang or nil end
function AimeriBridge.SetGang(identifier, gang, grade)
    if type(gang) ~= 'string' or gang == '' then return false end
    return AimeriBridge.Server.SetGang(identifier, gang, AimeriBridge.Utils.NormalizeGrade(grade)) == true
end
function AimeriBridge.HasGang(source, gang, minGrade)
    local playerData = AimeriBridge.GetPlayerData(source); if not playerData then return false end
    local primary = playerData.gang
    local memberships = playerData.gangs or {}
    local grade = primary and primary.name == gang and primary.grade or memberships[gang]
    return grade ~= nil and AimeriBridge.Utils.NormalizeGrade(grade) >= AimeriBridge.Utils.NormalizeGrade(minGrade)
end
exports('GetGangs', AimeriBridge.GetGangs); exports('GetGang', AimeriBridge.GetGang); exports('SetGang', AimeriBridge.SetGang); exports('HasGang', AimeriBridge.HasGang)
