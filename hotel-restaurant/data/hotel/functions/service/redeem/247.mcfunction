# ============================================================
# استبدال إيصال زجاجة ماء (247) - من خادم الغرف - 1E
# ============================================================

clear @s minecraft:paper{CustomModelData:247} 1
give @s minecraft:potion{Potion:"minecraft:water"} 1
scoreboard players set #amount hotel.sys 1
scoreboard players set #npc_type hotel.sys 2
function hotel:lib/credit_for_voucher
playsound minecraft:entity.item.pickup player @s ~ ~ ~ 1 1.2
tellraw @s [{"text":"✓ ","color":"green"},{"text":"زجاجة ماء","color":"aqua"}]
