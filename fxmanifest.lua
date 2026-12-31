fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'aimeri_bridge'
author 'Aimeri'
description 'Framework and dependency abstraction layer for Aimeri resources.'
version '1.0.1'

shared_scripts {
    '@ox_lib/init.lua',
    'config/config.lua',
    'shared/utils.lua',
    'shared/init.lua'
}

client_scripts {
    'client/adapters/qbox.lua',
    'client/adapters/qbcore.lua',
    'client/init.lua',
    'client/player.lua',
    'client/notify.lua',
    'client/callbacks.lua',
    'client/progress.lua',
    'client/target.lua'
}

server_scripts {
    'server/adapters/qbox.lua',
    'server/adapters/qbcore.lua',
    'server/init.lua',
    'server/player.lua',
    'server/jobs.lua',
    'server/gangs.lua',
    'server/economy.lua',
    'server/metadata.lua',
    'server/permissions.lua',
    'server/inventory.lua',
    'server/callbacks.lua',
    'server/shared_data.lua',
    'server/notify.lua',
    'server/diagnostics.lua'
}


dependency 'ox_lib'
