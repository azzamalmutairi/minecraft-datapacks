# ============================================================
# الخادم يستجيب للنداء
# @s = الخادم، at @s (في موقعه الحالي)
# ============================================================

# انقله إلى موقع اللاعب الذي ضغط الجرس
execute at @p[tag=bell_caller,limit=1] run tp @s ~ ~ ~

# اضبط TTL (30 ثانية يبقى عند الضيف)
scoreboard players set @s hotel.svc_ttl 30

# تأثيرات الوصول
playsound minecraft:entity.villager.celebrate player @a[distance=..10] ~ ~ ~ 1 1
particle minecraft:happy_villager ~ ~1.5 ~ 0.5 0.5 0.5 0.1 12

# أعلِم اللاعب
tellraw @p[tag=bell_caller,limit=1] [{"text":"🛎 ","color":"yellow"},{"text":"الخادم وصل! اشترِ منه ما تحتاج","color":"green"}]
tellraw @p[tag=bell_caller,limit=1] [{"text":"  سيعود لغرفته بعد ","color":"gray"},{"text":"30 ثانية","color":"yellow"}]

# أزل الـ tag من اللاعب (إشارة إن الاستدعاء نجح)
tag @p[tag=bell_caller,limit=1] remove bell_caller
