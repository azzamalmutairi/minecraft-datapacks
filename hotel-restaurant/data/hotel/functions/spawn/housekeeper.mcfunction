# ============================================================
# وضع خادم الغرف - متنقّل، يبدأ بالغرفة ويرد على الجرس
# ============================================================

execute unless score @s hotel.owns matches 1.. run tellraw @s [{"text":"⚠ ","color":"red"},{"text":"لازم تحجز أرض أولاً","color":"yellow"}]
execute if score @s hotel.owns matches 1.. run function hotel:lib/do_spawn_housekeeper
