# aimeri_bridge

A standalone framework/dependency abstraction resource for Aimeri scripts. Version **1.0.0**.

## Supported adapters

- Frameworks: QBOX (`qbx_core`), QBCore (`qb-core`)
- Inventory: `ox_inventory`, `qb-inventory`
- Targeting: `ox_target`, `qb-target`
- Notifications: `ox_lib` or framework notifications
- Progress: `ox_lib` or QBCore progressbar
- Shared utility/callback dependency: `ox_lib` (required)
- Database: `oxmysql` is supported by the Aimeri stack but is not required by the bridge itself

## Installation

1. Place `aimeri_bridge` in your server resources.
2. Edit `config/config.lua` and select the installed framework and integrations.
3. Ensure dependencies start before resources that consume the bridge.
4. Add `ensure aimeri_bridge` after the selected framework and integrations in `server.cfg`.
5. Add `dependency 'aimeri_bridge'` to each Aimeri resource's `fxmanifest.lua`.
6. Add `shared_script '@aimeri_bridge/import.lua'` to that resource's `fxmanifest.lua` before its scripts. This exposes the `AimeriBridge` proxy in that resource's Lua runtime.

Example order for a QBOX + ox stack:

```cfg
ensure oxmysql
ensure ox_lib
ensure qbx_core
ensure ox_inventory
ensure ox_target
ensure aimeri_bridge
```

QBCore example:

```cfg
ensure oxmysql
ensure ox_lib
ensure qb-core
ensure ox_inventory
ensure ox_target
ensure aimeri_bridge
```

## Configuration

All framework and integration selection is centralized in `config/config.lua`:

```lua
AimeriBridgeConfig = {
    Framework = 'auto', -- auto | qbox | qbcore
    Inventory = 'auto', -- auto | ox_inventory | qb-inventory | none
    Target = 'auto', -- auto | ox_target | qb-target | none
    Notify = 'auto', -- auto | ox_lib | framework | none
    Progressbar = 'auto', -- auto | ox_lib | framework | none
    Database = 'auto', -- auto | oxmysql | none
    Menu = 'auto',
    Input = 'auto',
    TextUI = 'auto',
    Debug = false,
    Strict = true
}
```

A resource does not set its own framework. Change `Framework` once in the bridge.

## Public API

Lua globals are isolated per FiveM resource. In a consuming resource, add `shared_script '@aimeri_bridge/import.lua'` to its `fxmanifest.lua`, then call the imported `AimeriBridge` proxy. You can also call the bridge exports directly with `exports.aimeri_bridge:FunctionName(...)`.

### Server player API

```lua
AimeriBridge.GetPlayer(source)
AimeriBridge.GetPlayerByCitizenId(citizenid) -- online
AimeriBridge.GetOfflinePlayer(citizenid) -- framework-native offline Player object
AimeriBridge.GetPlayerData(source)
AimeriBridge.GetIdentifier(source) -- citizenid
AimeriBridge.GetName(source)
AimeriBridge.GetPlayers() -- framework player map
AimeriBridge.GetOnlinePlayers() -- normalized list
AimeriBridge.GetPlayerSourceByCitizenId(citizenid)
```

`GetPlayer` returns the native framework Player object. `GetPlayerData` returns its PlayerData table. The returned native object is not a deep-copy or a security boundary.

### Jobs and gangs

```lua
AimeriBridge.GetJobs()
AimeriBridge.GetJob(source)
AimeriBridge.SetJob(sourceOrCitizenId, jobName, grade)
AimeriBridge.SetJobDuty(sourceOrCitizenId, onDuty)
AimeriBridge.HasJob(source, 'police', minimumGrade)
AimeriBridge.IsOnDuty(source)

AimeriBridge.GetGangs()
AimeriBridge.GetGang(source)
AimeriBridge.SetGang(sourceOrCitizenId, gangName, grade)
AimeriBridge.HasGang(source, 'lostmc', minimumGrade)
```

### Economy

```lua
AimeriBridge.GetMoney(sourceOrCitizenId, 'cash')
AimeriBridge.AddMoney(sourceOrCitizenId, 'bank', 500, 'reason')
AimeriBridge.RemoveMoney(sourceOrCitizenId, 'cash', 100, 'reason')
AimeriBridge.SetMoney(sourceOrCitizenId, 'bank', 2500, 'reason')
```

Allowed account names are `cash`, `bank`, and `crypto`. Validate authorization and amounts in your own server event before calling money-changing methods. Never accept an arbitrary amount/account from an untrusted client.

### Metadata

```lua
AimeriBridge.GetMetadata(sourceOrCitizenId, 'hunger')
AimeriBridge.SetMetadata(sourceOrCitizenId, 'reputation', 50)
AimeriBridge.AddMetadata(sourceOrCitizenId, 'reputation', 5)
AimeriBridge.UpdateMetadata(sourceOrCitizenId, 'reputation', function(current)
    return (tonumber(current) or 0) + 1
end)
```

### Permissions

```lua
AimeriBridge.HasPermission(source, 'admin')
AimeriBridge.IsAdmin(source)
AimeriBridge.GetGroups(source)
AimeriBridge.HasGroup(source, 'admin', 1)
AimeriBridge.GetPermissionGroup(source)
```

ACE permission `aimeri.admin` is checked by default. Configure `Permissions.AdminAce` in `config.lua`. Server console source `0` is treated as trusted.

### Inventory

```lua
AimeriBridge.GetItem(source, 'water', metadata)
AimeriBridge.GetItemCount(source, 'water', metadata)
AimeriBridge.HasItem(source, 'water', 2, metadata)
AimeriBridge.HasItem(source, { water = 2, bread = 1 })
AimeriBridge.CanCarryItem(source, 'water', 2, metadata)
AimeriBridge.AddItem(source, 'water', 2, metadata, slot)
AimeriBridge.RemoveItem(source, 'water', 2, metadata, slot)
AimeriBridge.RegisterUsableItem('phone', function(source, item) end)
```

`AddItem` and `RemoveItem` return the provider's success/result pair where available. The qb-inventory adapter expects the common `CanAddItem`, `AddItem`, and `RemoveItem` exports; check your installed qb-inventory fork if its export signatures differ. ox_inventory usable items are registered through its own export.

### Server notifications

```lua
AimeriBridge.Notify(source, 'Payment received.', 'success', 5000, 'Business')
```

### Callbacks

```lua
AimeriBridge.RegisterCallback('resource:server:getData', function(source, cb, ...)
    cb({ ok = true })
end)

AimeriBridge.TriggerClientCallback('resource:client:confirm', source, function(result)
    print('Client replied:', result)
end, 'argument')

-- Client-side counterpart: AimeriBridge.RegisterCallback('resource:client:confirm', handler)
-- Client can call AimeriBridge.TriggerServerCallback('resource:server:getData', args...)
```

Callbacks use the framework's callback transport. For ox_lib callback users, use `lib.callback` directly; no artificial wrapper is needed.

### Client API

```lua
AimeriBridge.GetPlayerData()
AimeriBridge.GetJob()
AimeriBridge.GetGang()
AimeriBridge.GetCitizenId()
AimeriBridge.IsLoggedIn()
AimeriBridge.IsOnDuty()
AimeriBridge.Notify('Saved!', 'success', 5000, 'Tablet')

local success = AimeriBridge.Progress({
    duration = 5000,
    label = 'Working...',
    canCancel = true,
    disable = { move = true, car = true, combat = true },
    anim = { dict = 'amb@world_human_clipboard@male@base', clip = 'base' }
})
```

### Targeting

```lua
AimeriBridge.AddEntityTarget(entity, {
    { name = 'open', label = 'Open', icon = 'fa-solid fa-box', onSelect = function(data) end }
}, 2.0)

AimeriBridge.AddModelTarget({ `prop_atm_01`, `prop_atm_02` }, {
    { name = 'use_atm', label = 'Use ATM', icon = 'fa-solid fa-credit-card', event = 'atm:client:open' }
}, 2.0)

local zoneId = AimeriBridge.AddBoxZone('example_zone', vec3(0.0, 0.0, 0.0), vec3(2.0, 2.0, 2.0), {
    { name = 'interact', label = 'Interact', event = 'example:client:interact' }
}, { rotation = 0, debug = false })
AimeriBridge.RemoveZone(zoneId)
```

Target option callbacks are intentionally passed through in provider-native form. For complex target options (bones, offsets, item/job restrictions), confirm the option schema against the selected target resource. The normalized options cover common Aimeri interactions.

### Shared data and status

```lua
local shared = AimeriBridge.GetSharedData() -- jobs, gangs, vehicles, items
local status = AimeriBridge.GetStatus()
```

Events:

- `aimeri_bridge:server:ready`
- `aimeri_bridge:client:ready`
- `aimeri_bridge:server:playerLoaded` (source, player)
- `aimeri_bridge:server:playerUnloaded` (source)
- `aimeri_bridge:client:playerLoaded` (player data)
- `aimeri_bridge:client:playerUnloaded`

## Diagnostics

Run `aimeri_bridge` in the server console (or in-game as an admin). `aimeri_bridge_test` prints the same dependency checks and a count. The diagnostics are informational; they do not test every export or prove compatibility with customized forks.

## Important integration notes

- The bridge does not replace a framework, inventory, targeting, database, or UI resource. Those dependencies must be installed and started.
- Database access is deliberately not abstracted: use `MySQL.*` from oxmysql directly. The bridge does not require oxmysql to start because it does not execute SQL itself.
- The QBOX adapter uses qbx_core exports; the QBCore adapter uses qb-core's core object and Player methods.
- Offline character lookup is exposed through each framework's native offline-player accessor. Mutating offline player objects directly is not normalized; use supported citizen-ID exports for money/metadata where available.
- The Bridge is a compatibility boundary, not an authorization layer. Every server event in a consuming resource must validate source, ownership, permissions, job/grade, item requirements, and amounts.
- Test against the exact server versions and forks in use. FiveM resources frequently customize exports and callback/event behavior.

## License

Provided for use within the Aimeri resource ecosystem.

## Automatic provider detection (v1.0.1)

All provider selections default to `auto`. The Bridge detects started resources and records whether each provider was detected or explicitly configured. Explicit configuration always wins; set a provider to `none` to disable an optional integration.

```lua
AimeriBridgeConfig = {
    Framework = 'auto', -- qbox | qbcore | auto
    Inventory = 'auto', -- ox_inventory | qb-inventory | none | auto
    Target = 'auto', -- ox_target | qb-target | none | auto
    Notify = 'auto', -- ox_lib | framework | none | auto
    Progressbar = 'auto', -- ox_lib | framework | none | auto
    Database = 'auto', -- oxmysql | none | auto
    Menu = 'auto', -- ox_lib | qb-menu | none | auto
    Input = 'auto', -- ox_lib | qb-input | none | auto
    TextUI = 'auto' -- ox_lib | framework | none | auto
}
```

Framework detection prefers `qbx_core` when both `qbx_core` and the QBCore compatibility resource are started, then falls back to `qb-core`. Inventory and targeting detection prefer the ox ecosystem, then the QBCore alternatives. `GetStatus()` exposes the selected providers and a `detected` table showing whether each was detected, configured, or unavailable.

**Dependency note:** `ox_lib` remains a required dependency in this release because the Bridge's callback API and shared initialization currently use ox_lib. The notification, progress, menu, input, and TextUI provider selections are still auto-resolved, but removing ox_lib entirely is not supported by this build.
