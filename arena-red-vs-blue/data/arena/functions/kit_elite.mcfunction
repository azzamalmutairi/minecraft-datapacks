# ================================================
# KIT 6: ELITE (النخبه)
# No totem - just strong guns + netherite
# ================================================

# Armor: netherite full
replaceitem entity @s armor.head minecraft:netherite_helmet
replaceitem entity @s armor.chest minecraft:netherite_chestplate
replaceitem entity @s armor.legs minecraft:netherite_leggings
replaceitem entity @s armor.feet minecraft:netherite_boots

# Offhand: shield
replaceitem entity @s weapon.offhand minecraft:shield

# Weapons
replaceitem entity @s hotbar.0 tac:scar_h
replaceitem entity @s hotbar.1 tac:colt_python

# Ammo
replaceitem entity @s hotbar.7 tac:bullet_308 60
replaceitem entity @s hotbar.8 tac:b_magnum 24

# Healing
give @s golden_apple 3

# Strength buff
effect give @s minecraft:strength 9999 0 true

title @s title [{"text":"👑 النخبه","color":"gold","bold":true}]
title @s subtitle [{"text":"SCAR-H + Python","color":"gray"}]
playsound minecraft:ui.toast.challenge_complete master @s
