function AimeriBridge.HasPermission(source, permission)
    if not source or source <= 0 then return true end
    if IsPlayerAceAllowed(source, AimeriBridge.Config.Permissions.AdminAce) then return true end
    if permission and IsPlayerAceAllowed(source, permission) then return true end
    if AimeriBridge.Server and AimeriBridge.Server.HasPermission(source, permission or 'admin') then return true end
    return false
end
function AimeriBridge.IsAdmin(source) return AimeriBridge.HasPermission(source, 'admin') end
function AimeriBridge.HasGroup(source, group, minimumGrade)
    if not source or type(group) ~= 'string' then return false end
    local groups = AimeriBridge.Server.GetGroups and AimeriBridge.Server.GetGroups(source) or {}
    local grade = groups[group]
    if grade == nil then return false end
    return AimeriBridge.Utils.NormalizeGrade(grade) >= AimeriBridge.Utils.NormalizeGrade(minimumGrade)
end
function AimeriBridge.GetGroups(source)
    return AimeriBridge.Server.GetGroups and AimeriBridge.Server.GetGroups(source) or {}
end
function AimeriBridge.GetPermissionGroup(source)
    local groups = AimeriBridge.GetGroups(source)
    for name in pairs(groups) do return name end
    local data = AimeriBridge.GetPlayerData(source)
    return data and (data.group or data.permission) or nil
end
exports('HasPermission', AimeriBridge.HasPermission); exports('IsAdmin', AimeriBridge.IsAdmin); exports('GetPermissionGroup', AimeriBridge.GetPermissionGroup); exports('GetGroups', AimeriBridge.GetGroups); exports('HasGroup', AimeriBridge.HasGroup)
