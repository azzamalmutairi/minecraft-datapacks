# ============================================================
# يعطي @s زمرد بقدر @s hotel.payout (loop)
# يستهلك من hotel.payout بحلقة: 64 → 9 (block) → 1
# ============================================================

# إذا 64 أو أكثر، أعطه ستاك زمرد
execute if score @s hotel.payout matches 64.. run scoreboard players remove @s hotel.payout 64
execute if score @s hotel.payout matches 64.. run give @s minecraft:emerald 64
execute if score @s hotel.payout matches 64.. run function hotel:lib/payout_loop

# 9..63: أعط بلوك زمرد (9 زمرد) لتقليل المساحة
execute if score @s hotel.payout matches 9..63 run scoreboard players remove @s hotel.payout 9
execute if score @s hotel.payout matches 9..63 run give @s minecraft:emerald_block 1
execute if score @s hotel.payout matches 9..63 run function hotel:lib/payout_loop

# 1..8: أعط زمرد فردي
execute if score @s hotel.payout matches 1..8 run scoreboard players remove @s hotel.payout 1
execute if score @s hotel.payout matches 1..8 run give @s minecraft:emerald 1
execute if score @s hotel.payout matches 1..8 run function hotel:lib/payout_loop
