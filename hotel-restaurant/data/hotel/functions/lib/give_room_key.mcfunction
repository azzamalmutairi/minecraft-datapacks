# ============================================================
# يعطي مفتاح غرفة مؤقت (CMD 301) باللاعب @s
# Pre: @s = اللاعب، #chosen_pid + #chosen_rid مضبوطين
# يستخدم spawn item + execute store لكتابة NBT الديناميكية
# ============================================================

# اسقط المفتاح كـ item entity برموز مؤقتة، علّمه fresh_key
execute at @s run summon minecraft:item ~ ~0.5 ~ {Item:{id:"minecraft:tripwire_hook",Count:1b,tag:{display:{Name:"{\"text\":\"🔑 مفتاح غرفة (مؤقت)\",\"color\":\"yellow\",\"italic\":false}",Lore:["{\"text\":\"يفتح بابك الخاص فقط\",\"color\":\"gray\",\"italic\":false}","{\"text\":\"ينتهي تلقائياً مع انتهاء الحجز\",\"color\":\"dark_gray\",\"italic\":false}"]},CustomModelData:301,HideFlags:127,RoomKey:1b,Plot:0,Room:0}},Tags:["fresh_key"],PickupDelay:0s}

# اكتب Plot و Room من المتغيرات
execute store result entity @e[type=item,tag=fresh_key,limit=1] Item.tag.Plot int 1 run scoreboard players get #chosen_pid hotel.sys
execute store result entity @e[type=item,tag=fresh_key,limit=1] Item.tag.Room int 1 run scoreboard players get #chosen_rid hotel.sys

# نظف tag مؤقت ليُلتقط طبيعياً
tag @e[type=item,tag=fresh_key] remove fresh_key
