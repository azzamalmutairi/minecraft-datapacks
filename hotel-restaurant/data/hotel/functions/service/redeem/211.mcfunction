# ============================================================
# استبدال إيصال خبز فاخر (211) - من النادل - 1E
# ============================================================

clear @s minecraft:paper{CustomModelData:211} 1
give @s minecraft:bread 1
scoreboard players set #amount hotel.sys 1
scoreboard players set #npc_type hotel.sys 3
function hotel:lib/credit_for_voucher
playsound minecraft:entity.item.pickup player @s ~ ~ ~ 1 1.2
tellraw @s [{"text":"✓ ","color":"green"},{"text":"خبز فاخر","color":"aqua"}]
