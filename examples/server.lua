-- Example: server-side usage from another resource.
local function giveBonus(source, amount)
    if not AimeriBridge.HasJob(source, 'mechanic', 2) then return false end
    return AimeriBridge.AddMoney(source, 'bank', amount, 'mechanic-bonus')
end

AimeriBridge.RegisterCallback('example:getEmployeeInfo', function(source, cb, target)
    local data = AimeriBridge.GetPlayerData(target or source)
    cb(data and { name = AimeriBridge.GetName(target or source), job = data.job, citizenid = data.citizenid } or nil)
end)
