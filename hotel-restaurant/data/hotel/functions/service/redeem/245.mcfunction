# ============================================================
# استبدال إيصال شراب الراحة الليلية (245) - من خادم الغرف - 4E
# ============================================================

clear @s minecraft:paper{CustomModelData:245} 1
give @s minecraft:potion{Potion:"minecraft:long_night_vision"} 1
scoreboard players set #amount hotel.sys 4
scoreboard players set #npc_type hotel.sys 2
function hotel:lib/credit_for_voucher
playsound minecraft:entity.item.pickup player @s ~ ~ ~ 1 1.2
tellraw @s [{"text":"✓ ","color":"green"},{"text":"شراب الراحة الليلية","color":"aqua"}]
