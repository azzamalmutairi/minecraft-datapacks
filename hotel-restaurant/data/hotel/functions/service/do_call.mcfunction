# ============================================================
# تنفيذ نداء الجرس (بعد التحقق من إن @s ضيف صالح)
# @s = اللاعب، at @s
# ============================================================

# أمسك tag مؤقتاً على اللاعب عشان نعرف وجهة الـ tp
tag @s add bell_caller

# تأثيرات الجرس
playsound minecraft:block.bell.use player @s ~ ~ ~ 1 1.2
particle minecraft:note ~ ~1.8 ~ 0.3 0.3 0.3 1 8

# نادي أقرب خادم غرف ضمن 40 بلوك
execute as @e[type=villager,tag=hotel_housekeeper,sort=nearest,limit=1,distance=..40] at @s run function hotel:service/respond_to_call

# إذا ما رد عليه خادم (لسه @s فيه tag bell_caller)، أعلِم اللاعب
execute if entity @s[tag=bell_caller] run tellraw @s [{"text":"⚠ ","color":"red"},{"text":"لا يوجد خادم غرف قريب — لازم تكون ضمن 40 بلوك","color":"yellow"}]
execute if entity @s[tag=bell_caller] run playsound minecraft:entity.villager.no player @s ~ ~ ~ 1 1

# أزل الـ tag مهما كان
tag @s remove bell_caller
