# ============================================================
# استبدال إيصال شراب الاستجمام (244) - من خادم الغرف - 5E
# ============================================================

clear @s minecraft:paper{CustomModelData:244} 1
give @s minecraft:potion{Potion:"minecraft:strong_healing"} 1
scoreboard players set #amount hotel.sys 5
scoreboard players set #npc_type hotel.sys 2
function hotel:lib/credit_for_voucher
playsound minecraft:entity.item.pickup player @s ~ ~ ~ 1 1.2
tellraw @s [{"text":"✓ ","color":"green"},{"text":"شراب الاستجمام","color":"aqua"}]
