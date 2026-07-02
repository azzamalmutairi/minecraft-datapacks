# ============================================================
# للاعب قريب يحمل مفتاح غرفة، تحقق هل يطابق هذا الباب
# @s = اللاعب، #marker_pid + #marker_rid = بيانات الباب الحالي
# يضبط #door_unlocked = 1 لو الكيف مطابق
# ============================================================

# اقرأ Plot من المفتاح
execute store result score @s hotel.held_pid run data get entity @s SelectedItem.tag.Plot

# 1 لو الفندق مطابق
scoreboard players set @s hotel.match_plot 0
execute if score @s hotel.held_pid = #marker_pid hotel.sys run scoreboard players set @s hotel.match_plot 1

# (أ) مفتاح Master (دائم) → يفتح أي غرفة في نفس الفندق
execute if score @s hotel.match_plot matches 1 if data entity @s SelectedItem.tag.Master run scoreboard players set #door_unlocked hotel.sys 1

# (ب) مفتاح غرفة محددة → اقرأ Room وتحقق
execute if score @s hotel.match_plot matches 1 unless data entity @s SelectedItem.tag.Master store result score @s hotel.held_rid run data get entity @s SelectedItem.tag.Room
execute if score @s hotel.match_plot matches 1 unless data entity @s SelectedItem.tag.Master if score @s hotel.held_rid = #marker_rid hotel.sys run scoreboard players set #door_unlocked hotel.sys 1
