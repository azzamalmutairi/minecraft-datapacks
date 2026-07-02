# ============================================================
# استبدال إيصال تفاح ذهبي (217) - من النادل - 8E
# ============================================================

clear @s minecraft:paper{CustomModelData:217} 1
give @s minecraft:golden_apple 1
scoreboard players set #amount hotel.sys 8
scoreboard players set #npc_type hotel.sys 3
function hotel:lib/credit_for_voucher
playsound minecraft:entity.item.pickup player @s ~ ~ ~ 1 1.2
tellraw @s [{"text":"✓ ","color":"green"},{"text":"تفاح ذهبي","color":"aqua"}]
