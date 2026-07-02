# ============================================================
# استبدال إيصال شوربة مفاجأة (220) - من النادل - 3E
# ============================================================

clear @s minecraft:paper{CustomModelData:220} 1
give @s minecraft:suspicious_stew 1
scoreboard players set #amount hotel.sys 3
scoreboard players set #npc_type hotel.sys 3
function hotel:lib/credit_for_voucher
playsound minecraft:entity.item.pickup player @s ~ ~ ~ 1 1.2
tellraw @s [{"text":"✓ ","color":"green"},{"text":"شوربة مفاجأة","color":"aqua"}]
