# ============================================================
# يرسبن موظف البلدية في موقع اللاعب ويربط الـ plot
# Pre: اللاعب @s, wand_active, hotel.wand_count=4
# ============================================================

# خصص رقم plot جديد
scoreboard players add #next_plot hotel.sys 1
scoreboard players operation @s hotel.owns = #next_plot hotel.sys
scoreboard players operation #target_plot hotel.sys = #next_plot hotel.sys

# طبق tag plot_N على الـ 4 corners التابعة للـ session
execute as @e[type=armor_stand,tag=wand_corner] if score @s hotel.session = @p[tag=wand_active,sort=nearest,limit=1,distance=..200] hotel.session run tag @s add plot_pending
function hotel:lib/tag_plot
execute as @e[type=armor_stand,tag=wand_corner,tag=!hotel_npc] run tag @s add hotel_npc

# أعطِ اللاعب tag owner_plot_N
function hotel:lib/set_owner_dispatch

# امنحه tag مالك
tag @s add hotel_owner

# نظف الجلسة
tag @s remove wand_active
scoreboard players reset @s hotel.wand_count
scoreboard players reset @s hotel.session
clear @s minecraft:carrot_on_a_stick{CustomModelData:401}

# رسبن موظف البلدية في موقع اللاعب
summon minecraft:villager ~ ~ ~ {CustomName:"{\"text\":\"🏛 موظف البلدية\",\"color\":\"blue\",\"italic\":false,\"bold\":true}",CustomNameVisible:1b,NoAI:1b,PersistenceRequired:1b,Silent:1b,Invulnerable:1b,Tags:["hotel_mayor","hotel_npc","plot_pending"],VillagerData:{level:5,profession:"minecraft:cartographer",type:"minecraft:plains"},Offers:{Recipes:[{buy:{id:"minecraft:emerald",Count:1b},sell:{id:"minecraft:paper",Count:1b,tag:{display:{Name:"{\"text\":\"🏨 ترخيص فندق\",\"color\":\"gold\",\"italic\":false,\"bold\":true}",Lore:["{\"text\":\"يفتح لك kit الفندق الكامل\",\"color\":\"gray\",\"italic\":false}"]},CustomModelData:501,IsHotelLicense:1b}},maxUses:1,rewardExp:0b,xp:0},{buy:{id:"minecraft:emerald",Count:1b},sell:{id:"minecraft:paper",Count:1b,tag:{display:{Name:"{\"text\":\"🍽 ترخيص مطعم\",\"color\":\"red\",\"italic\":false,\"bold\":true}",Lore:["{\"text\":\"(قريباً)\",\"color\":\"dark_gray\",\"italic\":false}"]},CustomModelData:502,IsHotelLicense:1b}},maxUses:1,rewardExp:0b,xp:0},{buy:{id:"minecraft:emerald",Count:1b},sell:{id:"minecraft:paper",Count:1b,tag:{display:{Name:"{\"text\":\"🗿 ترخيص مكان سياحي\",\"color\":\"light_purple\",\"italic\":false,\"bold\":true}",Lore:["{\"text\":\"(قريباً)\",\"color\":\"dark_gray\",\"italic\":false}"]},CustomModelData:503,IsHotelLicense:1b}},maxUses:1,rewardExp:0b,xp:0}]}}

# طبق plot_N على الـ mayor الجديد
function hotel:lib/tag_plot

# رسائل
tellraw @s [{"text":"━━━━━━━━━━━━━━━━━━━━━━","color":"gold"}]
tellraw @s [{"text":"✓ تم تسجيل أرضك رقم ","color":"green","bold":true},{"score":{"name":"@s","objective":"hotel.owns"},"color":"yellow","bold":true}]
tellraw @s [{"text":"🏛 موظف البلدية أمامك","color":"aqua"}]
tellraw @s [{"text":"اشترِ ترخيص فندق منه لتفعيل أعمالك","color":"gray"}]
tellraw @s [{"text":"━━━━━━━━━━━━━━━━━━━━━━","color":"gold"}]
playsound minecraft:ui.toast.challenge_complete player @s ~ ~ ~ 1 1
particle minecraft:totem_of_undying ~ ~1 ~ 0.5 1 0.5 0.3 80
