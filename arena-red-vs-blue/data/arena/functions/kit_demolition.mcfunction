# ================================================
# KIT 4: DEMOLITION (التدمير)
# ================================================

# Armor: iron full
replaceitem entity @s armor.head minecraft:iron_helmet
replaceitem entity @s armor.chest minecraft:iron_chestplate
replaceitem entity @s armor.legs minecraft:iron_leggings
replaceitem entity @s armor.feet minecraft:iron_boots

# Weapons
replaceitem entity @s hotbar.0 tac:rpg7
replaceitem entity @s hotbar.1 tac:m60

# Ammo
replaceitem entity @s hotbar.6 tac:rpg7_missile 3
replaceitem entity @s hotbar.7 tac:762x54 100

# Grenade
replaceitem entity @s hotbar.8 tac:baseball_grenade 2

# Healing
give @s golden_apple 2

# Fire resistance for RPG
effect give @s minecraft:fire_resistance 9999 0 true

title @s title [{"text":"💥 التدمير","color":"red","bold":true}]
title @s subtitle [{"text":"RPG-7 + M60","color":"gray"}]
playsound minecraft:entity.generic.explode master @s 0.5 1
