# ============================================================
# إلغاء جلسة تخطيط جارية - يحذف الـ corners والعصا
# ============================================================

execute unless entity @s[tag=wand_active] run tellraw @s [{"text":"⚠ ليس لديك جلسة نشطة","color":"yellow"}]

# امسح corners التابعة لهذه الجلسة
execute as @e[type=armor_stand,tag=wand_corner] if score @s hotel.session = @p[tag=wand_active,sort=nearest,limit=1] hotel.session run kill @s

tag @s remove wand_active
scoreboard players reset @s hotel.wand_count
scoreboard players reset @s hotel.session
clear @s minecraft:carrot_on_a_stick{CustomModelData:401}

tellraw @s [{"text":"✓ تم إلغاء جلسة التخطيط","color":"yellow"}]
