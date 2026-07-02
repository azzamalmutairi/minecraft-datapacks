# ============================================================
# إلغاء تسجيل غرفة - يحذف أقرب room_door marker ضمن 3 بلوكات
# يستدعيه المالك يدوياً: /function hotel:room/unmark_door
# ============================================================

execute unless entity @e[type=armor_stand,tag=room_door,distance=..3,limit=1] run tellraw @s [{"text":"⚠ ","color":"red"},{"text":"لا توجد غرفة مسجلة قريبة","color":"yellow"}]
execute if entity @e[type=armor_stand,tag=room_door,distance=..3,limit=1] run kill @e[type=armor_stand,tag=room_door,distance=..3,limit=1]
execute if entity @e[type=armor_stand,tag=room_door,distance=..3,limit=1] run tellraw @s [{"text":"🔓 ","color":"yellow"},{"text":"تم إلغاء تسجيل الغرفة","color":"aqua"}]
playsound minecraft:block.beacon.deactivate player @s ~ ~ ~ 1 0.8
