# ============================================================
# انتهت خدمة الخادم → أرجعه إلى غرفته
# @s = الخادم، at @s
# ============================================================

# اقرأ رقم البلوت من نفسه
function hotel:lib/read_plot_from_self

# أعلن للضيوف القريبين إن الخادم رجع
tellraw @a[distance=..15] [{"text":"🧹 ","color":"light_purple"},{"text":"الخادم عاد لغرفته","color":"gray"}]
playsound minecraft:entity.villager.work_cleric player @a[distance=..10] ~ ~ ~ 0.8 1

# أرجعه إلى armor_stand بـ tag hotel_hk_home + plot_N
function hotel:lib/return_housekeeper_home

# تأثير الرحيل
particle minecraft:cloud ~ ~1 ~ 0.3 0.3 0.3 0.05 10

# امسح TTL تماماً (عشان ما يعيد الترقير في التيك الجاي)
scoreboard players reset @s hotel.svc_ttl
