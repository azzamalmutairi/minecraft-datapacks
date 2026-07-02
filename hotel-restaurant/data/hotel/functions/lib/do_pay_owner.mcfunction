# ============================================================
# يدفع #amount زمرد لـ @s فوراً عبر payout_loop
# Pre: @s = اللاعب المالك، #amount hotel.sys = القيمة
# ============================================================

scoreboard players operation @s hotel.payout += #amount hotel.sys
function hotel:lib/payout_loop

# علم النظام إن الدفعة تمت
scoreboard players set #_paid hotel.sys 1

# رسالة جميلة بمقدار الدفعة
tellraw @s [{"text":"💰 ","color":"green"},{"text":"+","color":"green"},{"score":{"name":"#amount","objective":"hotel.sys"},"color":"yellow","bold":true},{"text":" زمرد","color":"green"},{"text":" من فندقك","color":"gray"}]

playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.5 1.5
