-- Set any provider to 'auto' to detect the first compatible started resource.
-- Explicit values override detection. Use 'none' to disable optional integrations.
AimeriBridgeConfig = {
    Framework = 'auto', -- auto | qbox | qbcore
    Inventory = 'auto', -- auto | ox_inventory | qb-inventory | none
    Target = 'auto', -- auto | ox_target | qb-target | none
    Notify = 'auto', -- auto | ox_lib | framework | none
    Progressbar = 'auto', -- auto | ox_lib | framework | none
    Database = 'auto', -- auto | oxmysql | none
    Menu = 'auto', -- auto | ox_lib | qb-menu | none
    Input = 'auto', -- auto | ox_lib | qb-input | none
    TextUI = 'auto', -- auto | ox_lib | framework | none
    Debug = false,
    Strict = true,
    Commands = { Diagnostics = 'aimeri_bridge', Test = 'aimeri_bridge_test' },
    Defaults = { NotifyDuration = 5000, ProgressCanCancel = true },
    Permissions = { AdminAce = 'aimeri.admin', Groups = { 'god', 'admin' } },
    InventoryOptions = { UseCanCarryCheck = true },
    TargetOptions = { Distance = 2.0 }
}
