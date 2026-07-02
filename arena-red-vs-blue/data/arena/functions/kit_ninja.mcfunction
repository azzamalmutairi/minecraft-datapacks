# ================================================
# KIT 5: NINJA (النينجا)
# No sword, no totem - just guns + speed
# ================================================

# Armor: black-dyed leather
replaceitem entity @s armor.head minecraft:leather_helmet{display:{color:1908001}}
replaceitem entity @s armor.chest minecraft:leather_chestplate{display:{color:1908001}}
replaceitem entity @s armor.legs minecraft:leather_leggings{display:{color:1908001}}
replaceitem entity @s armor.feet minecraft:leather_boots{display:{color:1908001}}

# Weapons
replaceitem entity @s hotbar.0 tac:vector45
replaceitem entity @s hotbar.1 tac:deagle_357

# Ammo
replaceitem entity @s hotbar.7 tac:round45 60
replaceitem entity @s hotbar.8 tac:ae50 14

# Healing
give @s golden_apple 3

# Speed II + Jump
effect give @s minecraft:speed 9999 1 true
effect give @s minecraft:jump_boost 9999 1 true

title @s title [{"text":"🗡 النينجا","color":"dark_purple","bold":true}]
title @s subtitle [{"text":"Vector + Desert Eagle","color":"gray"}]
playsound minecraft:entity.phantom.swoop master @s
