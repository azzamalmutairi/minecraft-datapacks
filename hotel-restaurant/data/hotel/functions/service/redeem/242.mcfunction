# ============================================================
# استبدال إيصال مصباح إضاءة (242) - من خادم الغرف - 2E
# ============================================================

clear @s minecraft:paper{CustomModelData:242} 1
give @s minecraft:lantern 1
scoreboard players set #amount hotel.sys 2
scoreboard players set #npc_type hotel.sys 2
function hotel:lib/credit_for_voucher
playsound minecraft:entity.item.pickup player @s ~ ~ ~ 1 1.2
tellraw @s [{"text":"✓ ","color":"green"},{"text":"مصباح إضاءة","color":"aqua"}]
