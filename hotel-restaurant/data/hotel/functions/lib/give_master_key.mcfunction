# ============================================================
# يعطي مفتاح Master (دائم، CMD 302) باللاعب @s
# Pre: @s = اللاعب، #target_plot مضبوط
# يفتح كل الأبواب في فندق #target_plot (Master:1b)
# ============================================================

execute at @s run summon minecraft:item ~ ~0.5 ~ {Item:{id:"minecraft:tripwire_hook",Count:1b,tag:{display:{Name:"{\"text\":\"🗝 مفتاح غرفة (دائم)\",\"color\":\"light_purple\",\"italic\":false,\"bold\":true}",Lore:["{\"text\":\"عضوية مدى الحياة\",\"color\":\"gold\",\"italic\":false}","{\"text\":\"يفتح كل غرف هذا الفندق\",\"color\":\"gray\",\"italic\":false}"]},CustomModelData:302,HideFlags:127,Enchantments:[{id:"minecraft:unbreaking",lvl:1s}],RoomKey:1b,Master:1b,Plot:0}},Tags:["fresh_master"],PickupDelay:0s}

execute store result entity @e[type=item,tag=fresh_master,limit=1] Item.tag.Plot int 1 run scoreboard players get #target_plot hotel.sys

tag @e[type=item,tag=fresh_master] remove fresh_master
