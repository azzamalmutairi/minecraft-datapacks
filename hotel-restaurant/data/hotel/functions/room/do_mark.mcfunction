# ============================================================
# تسجيل غرفة جديدة - يستدعى عند وجود باب حديد وعدم تسجيله مسبقاً
# @s = اللاعب، at = موقع نصف الباب السفلي
# #target_plot hotel.sys = رقم الفندق
# ============================================================

# زود عداد الغرف عند اللاعب
scoreboard players add @s hotel.my_rooms 1
scoreboard players operation #new_rid hotel.sys = @s hotel.my_rooms

# ضع marker عند موقع الباب
summon minecraft:armor_stand ~ ~ ~ {Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b,Tags:["room_door","hotel_npc","plot_pending","just_marked"],CustomName:"{\"text\":\"غرفة فندق\",\"color\":\"aqua\"}"}

# اضبط pid و rid للماركر الجديد فقط
execute as @e[type=armor_stand,tag=just_marked,distance=..0.5,limit=1] run scoreboard players operation @s hotel.door_pid = #target_plot hotel.sys
execute as @e[type=armor_stand,tag=just_marked,distance=..0.5,limit=1] run scoreboard players operation @s hotel.door_rid = #new_rid hotel.sys

# شل tag مؤقت — auto_tag_plot راح يضيف plot_N في التيك التالي
tag @e[type=armor_stand,tag=just_marked,distance=..0.5] remove just_marked

# وسّم وأخبر اللاعب
scoreboard players set @s hotel.mark_done 1
tellraw @s [{"text":"🚪 ","color":"aqua"},{"text":"تم تسجيل غرفة رقم ","color":"green"},{"score":{"name":"@s","objective":"hotel.my_rooms"},"color":"yellow","bold":true},{"text":" — حاملو مفتاحها فقط يفتحون هذا الباب","color":"green"}]
playsound minecraft:block.beacon.activate player @s ~ ~ ~ 1 1.5
particle minecraft:end_rod ~ ~1 ~ 0.3 0.5 0.3 0.05 30
