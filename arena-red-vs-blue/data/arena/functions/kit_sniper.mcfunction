# ================================================
# KIT 1: SNIPER (القناص)
# Player is @s, inventory already cleared
# ================================================

# Armor (auto-equipped via replaceitem)
replaceitem entity @s armor.head minecraft:chainmail_helmet
replaceitem entity @s armor.chest minecraft:leather_chestplate
replaceitem entity @s armor.legs minecraft:leather_leggings
replaceitem entity @s armor.feet minecraft:chainmail_boots

# Weapons in hotbar
replaceitem entity @s hotbar.0 tac:ai_awp
replaceitem entity @s hotbar.1 tac:m1911

# Ammo
replaceitem entity @s hotbar.7 tac:lapua338 30
replaceitem entity @s hotbar.8 tac:round45 16

# Healing
give @s golden_apple 2

title @s title [{"text":"🎯 القناص","color":"green","bold":true}]
title @s subtitle [{"text":"AWM .338 — مدى بعيد","color":"gray"}]
playsound minecraft:item.armor.equip_chain master @s
