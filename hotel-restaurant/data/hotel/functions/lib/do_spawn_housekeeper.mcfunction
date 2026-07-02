# ============================================================
# تنفيذ وضع خادم الغرف بـ trades خدمات
# ============================================================

scoreboard players operation #target_plot hotel.sys = @s hotel.owns

kill @e[type=villager,tag=hotel_housekeeper,distance=..3]

summon minecraft:villager ~ ~ ~ {CustomName:"{\"text\":\"🧹 خادم الغرف\",\"color\":\"light_purple\",\"italic\":false}",CustomNameVisible:1b,NoAI:1b,PersistenceRequired:1b,Silent:1b,Invulnerable:1b,Tags:["hotel_housekeeper","hotel_npc","plot_pending","svc_home"],VillagerData:{level:5,profession:"minecraft:shepherd",type:"minecraft:snow"},Offers:{Recipes:[{buy:{id:"minecraft:emerald",Count:1b},sell:{id:"minecraft:paper",Count:1b,tag:{display:{Name:"{\"text\":\"إيصال: منشفة فندقية\",\"color\":\"white\",\"italic\":false}"},CustomModelData:241,IsHotelVoucher:1b,VPrice:1}},maxUses:9999,rewardExp:0b,xp:0},{buy:{id:"minecraft:emerald",Count:2b},sell:{id:"minecraft:paper",Count:1b,tag:{display:{Name:"{\"text\":\"إيصال: مصباح إضاءة\",\"color\":\"yellow\",\"italic\":false}"},CustomModelData:242,IsHotelVoucher:1b,VPrice:2}},maxUses:9999,rewardExp:0b,xp:0},{buy:{id:"minecraft:emerald",Count:3b},sell:{id:"minecraft:paper",Count:1b,tag:{display:{Name:"{\"text\":\"إيصال: تغيير مفارش السرير\",\"color\":\"red\",\"italic\":false}"},CustomModelData:243,IsHotelVoucher:1b,VPrice:3}},maxUses:9999,rewardExp:0b,xp:0},{buy:{id:"minecraft:emerald",Count:5b},sell:{id:"minecraft:paper",Count:1b,tag:{display:{Name:"{\"text\":\"إيصال: شراب الاستجمام\",\"color\":\"light_purple\",\"italic\":false}"},CustomModelData:244,IsHotelVoucher:1b,VPrice:5}},maxUses:9999,rewardExp:0b,xp:0},{buy:{id:"minecraft:emerald",Count:4b},sell:{id:"minecraft:paper",Count:1b,tag:{display:{Name:"{\"text\":\"إيصال: شراب الراحة الليلية\",\"color\":\"blue\",\"italic\":false}"},CustomModelData:245,IsHotelVoucher:1b,VPrice:4}},maxUses:9999,rewardExp:0b,xp:0},{buy:{id:"minecraft:emerald",Count:2b},sell:{id:"minecraft:paper",Count:1b,tag:{display:{Name:"{\"text\":\"إيصال: زهور تزيين\",\"color\":\"green\",\"italic\":false}"},CustomModelData:246,IsHotelVoucher:1b,VPrice:2}},maxUses:9999,rewardExp:0b,xp:0},{buy:{id:"minecraft:emerald",Count:1b},sell:{id:"minecraft:paper",Count:1b,tag:{display:{Name:"{\"text\":\"إيصال: زجاجة ماء\",\"color\":\"aqua\",\"italic\":false}"},CustomModelData:247,IsHotelVoucher:1b,VPrice:1}},maxUses:9999,rewardExp:0b,xp:0}]}}

function hotel:lib/tag_plot

tellraw @s [{"text":"✓ تم وضع ","color":"green"},{"text":"خادم الغرف","color":"light_purple"},{"text":" - فندق رقم ","color":"green"},{"score":{"name":"@s","objective":"hotel.owns"},"color":"yellow"}]
tellraw @s [{"text":"  هذا موقعه الافتراضي. حدّد غرفته بـ ","color":"gray"},{"text":"/function hotel:spawn/housekeeper_home","color":"aqua"}]
