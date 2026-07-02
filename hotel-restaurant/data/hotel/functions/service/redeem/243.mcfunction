# ============================================================
# استبدال إيصال مفارش سرير (243) - من خادم الغرف - 3E
# ============================================================

clear @s minecraft:paper{CustomModelData:243} 1
give @s minecraft:red_bed 1
scoreboard players set #amount hotel.sys 3
scoreboard players set #npc_type hotel.sys 2
function hotel:lib/credit_for_voucher
playsound minecraft:entity.item.pickup player @s ~ ~ ~ 1 1.2
tellraw @s [{"text":"✓ ","color":"green"},{"text":"مفارش سرير","color":"aqua"}]
