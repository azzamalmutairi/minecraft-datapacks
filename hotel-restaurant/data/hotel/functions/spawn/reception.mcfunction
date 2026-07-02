# ============================================================
# وضع موظف الرسبشن - يستدعيه مالك الفندق فقط
# الموظف يحمل tag plot_N حسب فندق المالك
# ============================================================

# تأكد من أن المنفذ مالك بلوت
execute unless score @s hotel.owns matches 1.. run tellraw @s [{"text":"⚠ ","color":"red"},{"text":"لازم تحجز أرض أولاً: ","color":"yellow"},{"text":"/function hotel:plot/start","color":"aqua"}]
execute unless score @s hotel.owns matches 1.. run scoreboard players set #_abort hotel.sys 1
execute if score #_abort hotel.sys matches 1 run scoreboard players set #_abort hotel.sys 0
execute unless score @s hotel.owns matches 1.. run scoreboard players set #_skip hotel.sys 1

# نفذ فقط إذا كان مالك
execute if score @s hotel.owns matches 1.. run function hotel:lib/do_spawn_reception
scoreboard players reset #_skip hotel.sys
