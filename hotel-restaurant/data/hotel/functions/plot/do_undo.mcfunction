# ============================================================
# تنفيذ التراجع - يحذف آخر corner + lodestone
# Pre: @s = اللاعب, wand_active, hotel.wand_count >= 1
# ============================================================

# امسح lodestone فوق armor_stand (الـ armor_stand عند ~ ~-0.5 ~ والـ lodestone عند ~ ~-1 ~ من اللاعب الأصلي)
# نمشي على الـ armor_stand الذي session = اللاعب AND wand_count = اللاعب
execute at @e[type=armor_stand,tag=wand_corner] if score @s hotel.session = @p[tag=wand_active,limit=1] hotel.session if score @s hotel.wand_count = @p[tag=wand_active,limit=1] hotel.wand_count run setblock ~ ~-0.5 ~ minecraft:air replace minecraft:lodestone

# اقتل الـ armor_stand
execute as @e[type=armor_stand,tag=wand_corner] if score @s hotel.session = @p[tag=wand_active,limit=1] hotel.session if score @s hotel.wand_count = @p[tag=wand_active,limit=1] hotel.wand_count run kill @s

# قلل عداد اللاعب
scoreboard players remove @s hotel.wand_count 1

# رسائل ومؤثرات
tellraw @s [{"text":"↶ ","color":"yellow"},{"text":"تم حذف آخر زاوية","color":"aqua"},{"text":" — لديك ","color":"gray"},{"score":{"name":"@s","objective":"hotel.wand_count"},"color":"aqua"},{"text":" / 4","color":"gray"}]

playsound minecraft:block.amethyst_block.break player @s ~ ~ ~ 1 0.8
particle minecraft:smoke ~ ~1 ~ 0.3 0.3 0.3 0.05 20
