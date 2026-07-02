# ============================================================
# تراجع عن آخر زاوية في جلسة التخطيط
# ============================================================

execute unless entity @s[tag=wand_active] run tellraw @s [{"text":"⚠ ","color":"red"},{"text":"لا توجد جلسة تخطيط نشطة","color":"yellow"}]

execute if entity @s[tag=wand_active] unless score @s hotel.wand_count matches 1.. run tellraw @s [{"text":"⚠ ","color":"red"},{"text":"لم تضع أي زاوية بعد","color":"yellow"}]

execute if entity @s[tag=wand_active] if score @s hotel.wand_count matches 1.. run function hotel:plot/do_undo
