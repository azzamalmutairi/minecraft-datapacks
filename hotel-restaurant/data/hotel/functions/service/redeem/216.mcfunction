# ============================================================
# استبدال إيصال كوكيز (216) - من النادل - 1E (x3)
# ============================================================

clear @s minecraft:paper{CustomModelData:216} 1
give @s minecraft:cookie 3
scoreboard players set #amount hotel.sys 1
scoreboard players set #npc_type hotel.sys 3
function hotel:lib/credit_for_voucher
playsound minecraft:entity.item.pickup player @s ~ ~ ~ 1 1.2
tellraw @s [{"text":"✓ ","color":"green"},{"text":"كوكيز x3","color":"aqua"}]
