# ============================================================
# كشف ضغط جرس الخدمة (carrot on a stick)
# Pre: @s = اللاعب الذي ضغط، at @s
# ============================================================

# صفّر العداد فوراً (نمنع التكرار)
scoreboard players set @s hotel.bell 0

# تأكد إنه ضيف فعلي (مؤقت أو دائم)
execute unless entity @s[tag=hotel_guest] unless entity @s[tag=hotel_permanent] run tellraw @s [{"text":"⚠ ","color":"red"},{"text":"الجرس للنزلاء فقط — اشترِ حجزاً من الرسبشن أولاً","color":"yellow"}]
execute unless entity @s[tag=hotel_guest] unless entity @s[tag=hotel_permanent] run playsound minecraft:entity.villager.no player @s ~ ~ ~ 1 1

# باقي الكود فقط للنزلاء
execute if entity @s[tag=hotel_guest] run function hotel:service/do_call
execute if entity @s[tag=hotel_permanent] unless entity @s[tag=hotel_guest] run function hotel:service/do_call
