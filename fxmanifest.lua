fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'nd-pvp-vihud'
author 'openlewa'
description 'ND_Core money/character bridge for vi-hud; hunger and thirst stay hidden'
version '1.0.0'

shared_script '@ox_lib/init.lua'
client_script 'client.lua'

dependencies {
    'ND_Core',
    'vi-hud',
}
