# ================================================
# KIT 3: SOLDIER (الجندي)
# ================================================

# Armor: iron full
replaceitem entity @s armor.head minecraft:iron_helmet
replaceitem entity @s armor.chest minecraft:iron_chestplate
replaceitem entity @s armor.legs minecraft:iron_leggings
replaceitem entity @s armor.feet minecraft:iron_boots

# Offhand: shield
replaceitem entity @s weapon.offhand minecraft:shield

# Weapons
replaceitem entity @s hotbar.0 tac:m16a1
replaceitem entity @s hotbar.1 tac:glock_17

# Ammo
replaceitem entity @s hotbar.7 tac:nato_556_bullet 90
replaceitem entity @s hotbar.8 tac:9mm_round 32

# Healing
give @s golden_apple 2

title @s title [{"text":"🛡 الجندي","color":"blue","bold":true}]
title @s subtitle [{"text":"M16A1 — متوازن","color":"gray"}]
playsound minecraft:item.armor.equip_iron master @s
