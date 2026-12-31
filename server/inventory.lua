local function provider() return AimeriBridge.State.inventory or AimeriBridge.Config.Inventory end
local function ox() return provider() == 'ox_inventory' and AimeriBridge.Utils.ResourceStarted('ox_inventory') end
local function qb() return provider() == 'qb-inventory' and AimeriBridge.Utils.ResourceStarted('qb-inventory') end

function AimeriBridge.GetItem(source, item, metadata)
    if ox() then return exports.ox_inventory:GetItem(source, item, metadata, false) end
    if qb() then
        local p = AimeriBridge.GetPlayer(source); if not p then return nil end
        for _, entry in pairs(p.PlayerData.items or {}) do if entry and entry.name == item then
            if not metadata or json.encode(entry.info or entry.metadata or {}) == json.encode(metadata) then return entry end
        end end
    end
    return nil
end
function AimeriBridge.GetItemCount(source, item, metadata)
    if ox() then return exports.ox_inventory:GetItemCount(source, item, metadata) or 0 end
    local entry = AimeriBridge.GetItem(source, item, metadata); return entry and (entry.amount or entry.count or 0) or 0
end
function AimeriBridge.HasItem(source, item, amount, metadata)
    amount = tonumber(amount) or 1
    if type(item) == 'table' then
        for name, count in pairs(item) do if AimeriBridge.GetItemCount(source, name, metadata) < (tonumber(count) or 1) then return false end end
        return true
    end
    return AimeriBridge.GetItemCount(source, item, metadata) >= amount
end
function AimeriBridge.CanCarryItem(source, item, amount, metadata)
    amount = tonumber(amount) or 1
    if ox() then return exports.ox_inventory:CanCarryItem(source, item, amount, metadata) end
    if qb() then
        local result = exports['qb-inventory']:CanAddItem(source, item, amount)
        return result == true
    end
    return false
end
function AimeriBridge.AddItem(source, item, amount, metadata, slot)
    amount = tonumber(amount) or 1
    if amount < 1 then return false, 'invalid_amount' end
    if AimeriBridge.Config.InventoryOptions.UseCanCarryCheck and not AimeriBridge.CanCarryItem(source, item, amount, metadata) then return false, 'cannot_carry' end
    if ox() then return exports.ox_inventory:AddItem(source, item, amount, metadata, slot) end
    if qb() then return exports['qb-inventory']:AddItem(source, item, amount, slot, metadata, 'aimeri_bridge') end
    return false, 'inventory_unavailable'
end
function AimeriBridge.RemoveItem(source, item, amount, metadata, slot)
    amount = tonumber(amount) or 1
    if amount < 1 then return false, 'invalid_amount' end
    if ox() then return exports.ox_inventory:RemoveItem(source, item, amount, metadata, slot) end
    if qb() then return exports['qb-inventory']:RemoveItem(source, item, amount, slot, metadata) end
    return false, 'inventory_unavailable'
end
function AimeriBridge.RegisterUsableItem(item, callback)
    if type(item) ~= 'string' or item == '' or type(callback) ~= 'function' then return false end
    if AimeriBridge.State.framework == 'qbox' then
        exports.qbx_core:CreateUseableItem(item, callback)
        return true
    elseif AimeriBridge.State.framework == 'qbcore' then
        exports['qb-core']:GetCoreObject().Functions.CreateUseableItem(item, callback)
        return true
    end
    return false
end
exports('GetItem', AimeriBridge.GetItem); exports('GetItemCount', AimeriBridge.GetItemCount); exports('HasItem', AimeriBridge.HasItem); exports('CanCarryItem', AimeriBridge.CanCarryItem); exports('AddItem', AimeriBridge.AddItem); exports('RemoveItem', AimeriBridge.RemoveItem); exports('RegisterUsableItem', AimeriBridge.RegisterUsableItem)
