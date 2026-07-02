# ============================================================
# استبدال إيصال دجاج مشوي (213) - من النادل - 2E
# ============================================================

clear @s minecraft:paper{CustomModelData:213} 1
give @s minecraft:cooked_chicken 1
scoreboard players set #amount hotel.sys 2
scoreboard players set #npc_type hotel.sys 3
function hotel:lib/credit_for_voucher
playsound minecraft:entity.item.pickup player @s ~ ~ ~ 1 1.2
tellraw @s [{"text":"✓ ","color":"green"},{"text":"دجاج مشوي","color":"aqua"}]
