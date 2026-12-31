local function validMoney(account, amount)
    return type(account) == 'string' and ({ cash = true, bank = true, crypto = true })[account] == true and AimeriBridge.Utils.ValidNumber(amount) and amount >= 0
end
function AimeriBridge.GetMoney(identifier, account) return AimeriBridge.Server.GetMoney(identifier, account) end
function AimeriBridge.AddMoney(identifier, account, amount, reason)
    if not validMoney(account, amount) then return false end
    return AimeriBridge.Server.AddMoney(identifier, account, amount, reason or 'aimeri_bridge') == true
end
function AimeriBridge.RemoveMoney(identifier, account, amount, reason)
    if not validMoney(account, amount) then return false end
    return AimeriBridge.Server.RemoveMoney(identifier, account, amount, reason or 'aimeri_bridge') == true
end
function AimeriBridge.SetMoney(identifier, account, amount, reason)
    if not validMoney(account, amount) then return false end
    return AimeriBridge.Server.SetMoney(identifier, account, amount, reason or 'aimeri_bridge') == true
end
exports('GetMoney', AimeriBridge.GetMoney); exports('AddMoney', AimeriBridge.AddMoney); exports('RemoveMoney', AimeriBridge.RemoveMoney); exports('SetMoney', AimeriBridge.SetMoney)
