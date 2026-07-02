# ================================================
# KIT 2: RUSHER (الإغاره)
# ================================================

# Armor: leather full
replaceitem entity @s armor.head minecraft:leather_helmet
replaceitem entity @s armor.chest minecraft:leather_chestplate
replaceitem entity @s armor.legs minecraft:leather_leggings
replaceitem entity @s armor.feet minecraft:leather_boots

# Weapons
replaceitem entity @s hotbar.0 tac:aa_12
replaceitem entity @s hotbar.1 tac:micro_uzi

# Ammo
replaceitem entity @s hotbar.7 tac:10_gauge_round 40
replaceitem entity @s hotbar.8 tac:round45 60

# Healing
give @s golden_apple 2

# Speed buff
effect give @s minecraft:speed 9999 1 true

title @s title [{"text":"⚡ الإغاره","color":"yellow","bold":true}]
title @s subtitle [{"text":"AA-12 — سرعه وقتل قريب","color":"gray"}]
playsound minecraft:entity.horse.gallop master @s
