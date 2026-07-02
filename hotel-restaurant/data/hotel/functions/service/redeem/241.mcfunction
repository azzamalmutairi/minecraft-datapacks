# ============================================================
# استبدال إيصال منشفة فندقية (241) - من خادم الغرف - 1E
# ============================================================

clear @s minecraft:paper{CustomModelData:241} 1
give @s minecraft:white_carpet 1
scoreboard players set #amount hotel.sys 1
scoreboard players set #npc_type hotel.sys 2
function hotel:lib/credit_for_voucher
playsound minecraft:entity.item.pickup player @s ~ ~ ~ 1 1.2
tellraw @s [{"text":"✓ ","color":"green"},{"text":"منشفة فندقية","color":"aqua"}]
