-- Example: client-side usage from another resource.
RegisterCommand('bridgeprogress', function()
    local completed = AimeriBridge.Progress({ duration = 3000, label = 'Testing Aimeri Bridge', canCancel = true,
        disable = { move = true, car = true, combat = true } })
    AimeriBridge.Notify(completed and 'Progress completed.' or 'Progress cancelled.', completed and 'success' or 'error')
end)
