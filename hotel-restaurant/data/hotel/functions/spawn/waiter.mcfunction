# ============================================================
# وضع نادل المطعم - يستدعيه مالك الفندق فقط
# ============================================================

execute unless score @s hotel.owns matches 1.. run tellraw @s [{"text":"⚠ ","color":"red"},{"text":"لازم تحجز أرض أولاً: ","color":"yellow"},{"text":"/function hotel:plot/start","color":"aqua"}]
execute if score @s hotel.owns matches 1.. run function hotel:lib/do_spawn_waiter
