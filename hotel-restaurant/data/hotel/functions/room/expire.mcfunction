# ============================================================
# انتهاء الحجز - إزالة الصلاحيات وسحب المفتاح
# ============================================================

tag @s remove hotel_guest
scoreboard players reset @s hotel.timer

# سحب مفتاح الغرفة المؤقت
clear @s minecraft:tripwire_hook{CustomModelData:301}

# رسالة وداع
tellraw @s [{"text":"━━━━━━━━━━━━━━━━━━━━━━","color":"red"}]
tellraw @s [{"text":"⏱ انتهى وقت إقامتك","color":"red","bold":true}]
tellraw @s [{"text":"شكراً لاختيارك فندق المدينة","color":"yellow"}]
tellraw @s [{"text":"يمكنك الحجز مجدداً من الرسبشن","color":"gray"}]
tellraw @s [{"text":"━━━━━━━━━━━━━━━━━━━━━━","color":"red"}]

playsound minecraft:block.bell.use player @s ~ ~ ~ 1 0.7
