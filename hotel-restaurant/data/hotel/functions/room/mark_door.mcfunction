# ============================================================
# عصا تحديد الغرف (CMD 411) - تُستدعى من tick.mcfunction
# قف أمام باب حديد واضغط يمين → يسجل الباب كغرفة
# يبحث في 6 اتجاهات: ~ ~ ~، ~±1، ~ ~ ~±1، ~ ~-1 ~
# @s = اللاعب، at @s = موقع اللاعب
# ============================================================

# تأكد من ملكية الفندق
execute unless score @s hotel.owns matches 1.. run tellraw @s [{"text":"⚠ ","color":"red"},{"text":"لا تملك فندقاً — لا يمكنك تحديد غرف","color":"yellow"}]
execute unless score @s hotel.owns matches 1.. run playsound minecraft:entity.villager.no player @s ~ ~ ~ 1 0.7

# guard: مرة واحدة فقط في كل ضغطة
scoreboard players set @s hotel.mark_done 0

# نسخ رقم الفندق لـ #target_plot لاستخدامه في وسم الـ marker
execute if score @s hotel.owns matches 1.. run scoreboard players operation #target_plot hotel.sys = @s hotel.owns

# جرب 6 مواقع محتملة لأقرب باب حديد (نصفه السفلي)
execute if score @s hotel.owns matches 1.. if score @s hotel.mark_done matches 0 if block ~ ~ ~ minecraft:iron_door[half=lower] run function hotel:room/try_mark_here
execute if score @s hotel.owns matches 1.. if score @s hotel.mark_done matches 0 positioned ~1 ~ ~ if block ~ ~ ~ minecraft:iron_door[half=lower] run function hotel:room/try_mark_here
execute if score @s hotel.owns matches 1.. if score @s hotel.mark_done matches 0 positioned ~-1 ~ ~ if block ~ ~ ~ minecraft:iron_door[half=lower] run function hotel:room/try_mark_here
execute if score @s hotel.owns matches 1.. if score @s hotel.mark_done matches 0 positioned ~ ~ ~1 if block ~ ~ ~ minecraft:iron_door[half=lower] run function hotel:room/try_mark_here
execute if score @s hotel.owns matches 1.. if score @s hotel.mark_done matches 0 positioned ~ ~ ~-1 if block ~ ~ ~ minecraft:iron_door[half=lower] run function hotel:room/try_mark_here
execute if score @s hotel.owns matches 1.. if score @s hotel.mark_done matches 0 positioned ~ ~-1 ~ if block ~ ~ ~ minecraft:iron_door[half=lower] run function hotel:room/try_mark_here

# لم يوجد باب
execute if score @s hotel.owns matches 1.. if score @s hotel.mark_done matches 0 run tellraw @s [{"text":"⚠ ","color":"red"},{"text":"لم أجد باب حديد قريب — قف ملاصقاً للباب وحاول مرة أخرى","color":"yellow"}]
