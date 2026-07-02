# ============================================================
# تنفيذ وضع موظف الرسبشن (بعد التحقق من الملكية)
# ============================================================

# نسخ رقم بلوت المالك إلى #target_plot
scoreboard players operation #target_plot hotel.sys = @s hotel.owns

# إزالة أي رسبشن قديم في موقع قريب (تنظيف عند إعادة الوضع)
kill @e[type=villager,tag=hotel_reception,distance=..3]

# Summon receptionist بـ tag plot_pending
summon minecraft:villager ~ ~ ~ {CustomName:"{\"text\":\"📋 موظف الرسبشن\",\"color\":\"gold\",\"italic\":false}",CustomNameVisible:1b,NoAI:1b,PersistenceRequired:1b,Silent:1b,Invulnerable:1b,Tags:["hotel_reception","hotel_npc","plot_pending"],VillagerData:{level:5,profession:"minecraft:cleric",type:"minecraft:desert"},Offers:{Recipes:[{buy:{id:"minecraft:emerald",Count:10b},sell:{id:"minecraft:paper",Count:1b,tag:{display:{Name:"{\"text\":\"إيصال حجز مؤقت\",\"color\":\"yellow\",\"italic\":false}",Lore:["{\"text\":\"حجز غرفة لمدة 10 دقائق\",\"color\":\"gray\",\"italic\":false}","{\"text\":\"سيتم تفعيل الحجز فور استلام الإيصال\",\"color\":\"dark_gray\",\"italic\":false}"]},CustomModelData:201,IsHotelVoucher:1b,VPrice:10}},maxUses:9999,rewardExp:0b,xp:0},{buy:{id:"minecraft:emerald",Count:50b},sell:{id:"minecraft:paper",Count:1b,tag:{display:{Name:"{\"text\":\"عقد شراء غرفة دائمة\",\"color\":\"light_purple\",\"italic\":false}",Lore:["{\"text\":\"عضوية مدى الحياة في فندق المدينة\",\"color\":\"gray\",\"italic\":false}","{\"text\":\"وصول دائم لجميع الغرف\",\"color\":\"dark_gray\",\"italic\":false}"]},CustomModelData:202,IsHotelVoucher:1b,VPrice:50}},maxUses:9999,rewardExp:0b,xp:0}]}}

# تطبيق plot_N
function hotel:lib/tag_plot

tellraw @s [{"text":"✓ تم وضع ","color":"green"},{"text":"موظف الرسبشن","color":"gold"},{"text":" - فندق رقم ","color":"green"},{"score":{"name":"@s","objective":"hotel.owns"},"color":"yellow"}]
