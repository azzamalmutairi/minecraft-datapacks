# ============================================================
# استبدال إيصال زهور تزيين (246) - من خادم الغرف - 2E (x3)
# ============================================================

clear @s minecraft:paper{CustomModelData:246} 1
give @s minecraft:poppy 3
scoreboard players set #amount hotel.sys 2
scoreboard players set #npc_type hotel.sys 2
function hotel:lib/credit_for_voucher
playsound minecraft:entity.item.pickup player @s ~ ~ ~ 1 1.2
tellraw @s [{"text":"✓ ","color":"green"},{"text":"زهور تزيين x3","color":"aqua"}]
