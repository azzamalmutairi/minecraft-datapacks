# ============================================================
# تنفيذ غرفة خادم الغرف
# ============================================================

scoreboard players operation #target_plot hotel.sys = @s hotel.owns

# امسح غرفة الخادم القديمة لنفس البلوت (نطاق واسع لأنها قد تكون بعيدة)
kill @e[type=armor_stand,tag=hotel_hk_home,distance=..200]

summon minecraft:armor_stand ~ ~ ~ {Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b,Tags:["hotel_hk_home","hotel_npc","plot_pending"],CustomName:"{\"text\":\"غرفة خادم الغرف\",\"color\":\"light_purple\"}"}

function hotel:lib/tag_plot

tellraw @s [{"text":"✓ غرفة خادم الغرف تم تحديدها","color":"green"}]
tellraw @s [{"text":"  سيرجع إليها تلقائياً بعد كل خدمة","color":"gray"}]
