local function statusLine(name, state)
    return ('%-18s %s'):format(name, state and '^2AVAILABLE^7' or '^1MISSING^7')
end
function AimeriBridge.Diagnostics()
    local frameworkResource = AimeriBridge.State.framework == 'qbox' and 'qbx_core' or AimeriBridge.State.framework == 'qbcore' and 'qb-core' or nil
    local checks = {
        { 'Framework', frameworkResource ~= nil and AimeriBridge.Utils.ResourceStarted(frameworkResource), frameworkResource or 'undetected' },
        { 'Inventory', AimeriBridge.Utils.ResourceStarted(AimeriBridge.State.inventory), AimeriBridge.State.inventory },
        { 'Target', AimeriBridge.State.target == 'none' or AimeriBridge.Utils.ResourceStarted(AimeriBridge.State.target), AimeriBridge.State.target },
        { 'Database', AimeriBridge.State.database == 'none' and false or AimeriBridge.Utils.ResourceStarted(AimeriBridge.State.database), AimeriBridge.State.database },
        { 'ox_lib', AimeriBridge.Utils.ResourceStarted('ox_lib'), 'ox_lib' },
        { 'Menu', AimeriBridge.State.menu ~= 'none', AimeriBridge.State.menu },
        { 'Input', AimeriBridge.State.input ~= 'none', AimeriBridge.State.input },
        { 'TextUI', AimeriBridge.State.textui ~= 'none', AimeriBridge.State.textui }
    }
    print(('^5========== aimeri_bridge v%s ==========^7'):format(AimeriBridge.Version))
    print(('Framework: %s | Inventory: %s | Target: %s'):format(tostring(AimeriBridge.State.framework), tostring(AimeriBridge.State.inventory), tostring(AimeriBridge.State.target)))
    print(('Initialized: %s'):format(tostring(AimeriBridge.State.ready)))
    for _, check in ipairs(checks) do print(statusLine(check[1] .. ' (' .. tostring(check[3]) .. ')', check[2])) end
    print('^5======================================^7')
    return checks
end

RegisterCommand(AimeriBridge.Config.Commands.Diagnostics, function(source)
    if source ~= 0 and not AimeriBridge.IsAdmin(source) then return end
    AimeriBridge.Diagnostics()
    if source > 0 then AimeriBridge.Notify(source, 'Bridge diagnostics printed to server console.', 'inform') end
end, false)

RegisterCommand(AimeriBridge.Config.Commands.Test, function(source)
    if source ~= 0 and not AimeriBridge.IsAdmin(source) then return end
    local checks = AimeriBridge.Diagnostics()
    local passed = 0
    for _, item in ipairs(checks) do if item[2] then passed = passed + 1 end end
    print(('^5[aimeri_bridge]^7 Diagnostic checks: %d/%d available.'):format(passed, #checks))
end, false)
