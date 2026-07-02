# ============================================================
# استبدال إيصال سمك مشوي (214) - من النادل - 2E
# ============================================================

clear @s minecraft:paper{CustomModelData:214} 1
give @s minecraft:cooked_salmon 1
scoreboard players set #amount hotel.sys 2
scoreboard players set #npc_type hotel.sys 3
function hotel:lib/credit_for_voucher
playsound minecraft:entity.item.pickup player @s ~ ~ ~ 1 1.2
tellraw @s [{"text":"✓ ","color":"green"},{"text":"سمك مشوي","color":"aqua"}]
