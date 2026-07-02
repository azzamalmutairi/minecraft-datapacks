# ============================================================
# تنفيذ حجز مؤقت - يستدعى تلقائياً عندما يستلم اللاعب الإيصال
# @s = اللاعب
# يدفع لمالك الفندق + يعطي اللاعب مفتاح غرفة عشوائية + جرس
# ============================================================

# قيد قيمة البيع لمالك الفندق (10E) — credit_for_voucher يضبط #target_plot
scoreboard players set #amount hotel.sys 10
scoreboard players set #npc_type hotel.sys 1
function hotel:lib/credit_for_voucher

# سحب الإيصال
clear @s minecraft:paper{CustomModelData:201} 1

# لو اللاعب عضو دائم، أرجع له الزمرد ولا تعطي مفتاح
execute if entity @s[tag=hotel_permanent] run tellraw @s [{"text":"ℹ ","color":"aqua"},{"text":"أنت عضو دائم — لا حاجة لحجز مؤقت، أُعيد لك الزمرد","color":"yellow"}]
execute if entity @s[tag=hotel_permanent] run give @s minecraft:emerald 10
execute if entity @s[tag=hotel_permanent] run playsound minecraft:entity.villager.no player @s ~ ~ ~ 1 1

# اختر غرفة عشوائية من فندق المالك (يستخدم #target_plot)
execute unless entity @s[tag=hotel_permanent] run function hotel:lib/pick_random_room

# لو ما لقي غرفة مسجلة، رد الفلوس واعتذر
execute unless entity @s[tag=hotel_permanent] if score #chosen_pid hotel.sys matches 0 run tellraw @s [{"text":"⚠ ","color":"red"},{"text":"لم يحدد المالك أي غرف بعد — أُعيد لك الزمرد","color":"yellow"}]
execute unless entity @s[tag=hotel_permanent] if score #chosen_pid hotel.sys matches 0 run give @s minecraft:emerald 10
execute unless entity @s[tag=hotel_permanent] if score #chosen_pid hotel.sys matches 0 run playsound minecraft:entity.villager.no player @s ~ ~ ~ 1 0.8

# لو لقي غرفة، فعّل الحجز
execute unless entity @s[tag=hotel_permanent] if score #chosen_pid hotel.sys matches 1.. run tag @s add hotel_guest
execute unless entity @s[tag=hotel_permanent] if score #chosen_pid hotel.sys matches 1.. run scoreboard players set @s hotel.timer 600
execute unless entity @s[tag=hotel_permanent] if score #chosen_pid hotel.sys matches 1.. run function hotel:lib/give_room_key
execute unless entity @s[tag=hotel_permanent] if score #chosen_pid hotel.sys matches 1.. run give @s minecraft:carrot_on_a_stick{display:{Name:"{\"text\":\"🛎 جرس الخدمة\",\"color\":\"gold\",\"italic\":false}",Lore:["{\"text\":\"اضغط بزر يمين لاستدعاء خادم الغرف\",\"color\":\"gray\",\"italic\":false}"]},CustomModelData:311,HideFlags:127} 1
execute unless entity @s[tag=hotel_permanent] if score #chosen_pid hotel.sys matches 1.. run tellraw @s [{"text":"━━━━━━━━━━━━━━━━━━━━━━","color":"gold"}]
execute unless entity @s[tag=hotel_permanent] if score #chosen_pid hotel.sys matches 1.. run tellraw @s [{"text":"✓ تم تأكيد الحجز","color":"green","bold":true}]
execute unless entity @s[tag=hotel_permanent] if score #chosen_pid hotel.sys matches 1.. run tellraw @s [{"text":"تم تخصيص غرفة رقم ","color":"gray"},{"score":{"name":"#chosen_rid","objective":"hotel.sys"},"color":"aqua","bold":true},{"text":" — مفتاحها معك","color":"gray"}]
execute unless entity @s[tag=hotel_permanent] if score #chosen_pid hotel.sys matches 1.. run tellraw @s [{"text":"المدة: ","color":"gray"},{"text":"10 دقائق","color":"yellow"}]
execute unless entity @s[tag=hotel_permanent] if score #chosen_pid hotel.sys matches 1.. run tellraw @s [{"text":"تفضل بدخول الفندق، إقامة سعيدة","color":"aqua"}]
execute unless entity @s[tag=hotel_permanent] if score #chosen_pid hotel.sys matches 1.. run tellraw @s [{"text":"━━━━━━━━━━━━━━━━━━━━━━","color":"gold"}]
execute unless entity @s[tag=hotel_permanent] if score #chosen_pid hotel.sys matches 1.. at @s run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.4
