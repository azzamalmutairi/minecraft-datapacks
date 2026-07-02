# ============================================================
# لما يلقى باب حديد، يتأكد إنه ليس مُسجلاً مسبقاً، ثم يسجله
# @s = اللاعب، at = موقع نصف الباب السفلي
# #target_plot hotel.sys = رقم الفندق (مضبوط من mark_door)
# ============================================================

# لو في marker موجود بالفعل عند هذا الباب → تجاهل وعلّم mark_done
execute if entity @e[type=armor_stand,tag=room_door,distance=..0.5] run scoreboard players set @s hotel.mark_done 1
execute if entity @e[type=armor_stand,tag=room_door,distance=..0.5] run tellraw @s [{"text":"ℹ ","color":"aqua"},{"text":"هذا الباب مُسجَّل مسبقاً كغرفة","color":"yellow"}]
execute if entity @e[type=armor_stand,tag=room_door,distance=..0.5] run playsound minecraft:block.note_block.bass player @s ~ ~ ~ 1 0.7

# لو ما في → سجل الغرفة
execute unless entity @e[type=armor_stand,tag=room_door,distance=..0.5] run function hotel:room/do_mark
