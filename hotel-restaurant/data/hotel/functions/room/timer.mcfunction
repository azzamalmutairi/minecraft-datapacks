# ============================================================
# عد تنازلي لمدة الإقامة - يشتغل كل ثانية
# ============================================================

# إنقاص عداد كل لاعب حاجز
scoreboard players remove @a[tag=hotel_guest] hotel.timer 1

# تحذير عند تبقي دقيقة واحدة (60 ثانية)
execute as @a[tag=hotel_guest,scores={hotel.timer=60}] run tellraw @s [{"text":"⏰ ","color":"yellow"},{"text":"تنبيه: تبقى ","color":"gold"},{"text":"دقيقة واحدة","color":"red","bold":true},{"text":" على انتهاء الحجز","color":"gold"}]
execute as @a[tag=hotel_guest,scores={hotel.timer=60}] at @s run playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1 1

# تحذير عند 10 ثوان
execute as @a[tag=hotel_guest,scores={hotel.timer=10}] run tellraw @s [{"text":"⚠ ","color":"red"},{"text":"الحجز سينتهي خلال ","color":"yellow"},{"text":"10 ثوان","color":"red","bold":true}]
execute as @a[tag=hotel_guest,scores={hotel.timer=10}] at @s run playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1 0.5

# انتهاء الحجز
execute as @a[tag=hotel_guest,scores={hotel.timer=..0}] run function hotel:room/expire
