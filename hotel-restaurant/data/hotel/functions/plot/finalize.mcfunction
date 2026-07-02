# ============================================================
# إنهاء جلسة التخطيط - يرسبن موظف البلدية في موقع اللاعب
# يستدعى يدوياً بعد 4 زوايا. اللاعب يقف في النص ثم ينفذ.
# ============================================================

# تأكد إن الجلسة نشطة وأن لديه 4 زوايا
execute unless entity @s[tag=wand_active] run tellraw @s [{"text":"⚠ ","color":"red"},{"text":"ليس لديك جلسة تخطيط نشطة. ابدأ بـ /function hotel:plot/start","color":"yellow"}]
execute unless entity @s[tag=wand_active] run scoreboard players set #_abort hotel.sys 1

execute unless score #_abort hotel.sys matches 1 unless score @s hotel.wand_count matches 4 run tellraw @s [{"text":"⚠ ","color":"red"},{"text":"لازم تحدد 4 زوايا أولاً (لديك ","color":"yellow"},{"score":{"name":"@s","objective":"hotel.wand_count"},"color":"aqua"},{"text":")","color":"yellow"}]
execute unless score #_abort hotel.sys matches 1 unless score @s hotel.wand_count matches 4 run scoreboard players set #_abort hotel.sys 1

# تحقق الحد الأقصى للـ plots
execute unless score #_abort hotel.sys matches 1 if score #next_plot hotel.sys matches 50.. run tellraw @s [{"text":"❌ الحد الأقصى (50 فندق) تم الوصول إليه","color":"red"}]
execute unless score #_abort hotel.sys matches 1 if score #next_plot hotel.sys matches 50.. run scoreboard players set #_abort hotel.sys 1

# تنفيذ الإنهاء
execute unless score #_abort hotel.sys matches 1 run function hotel:plot/spawn_mayor

scoreboard players reset #_abort hotel.sys
