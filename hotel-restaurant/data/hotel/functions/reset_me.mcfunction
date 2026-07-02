# ============================================================
# مسح بيانات اللاعب الشخصية فقط - لإعادة التجربة من الصفر
# يبقي النظام والقرويين والأهداف العامة شغالة
# ============================================================

# لو في جلسة تخطيط نشطة، نظفها أولاً
execute if entity @s[tag=wand_active] run function hotel:plot/cancel

# لو ما يملك فندقاً ولا في جلسة، رسالة فقط
execute unless score @s hotel.owns matches 1.. unless entity @s[tag=hotel_guest] unless entity @s[tag=hotel_permanent] run tellraw @s [{"text":"ℹ ","color":"aqua"},{"text":"ليس لديك بيانات لمسحها","color":"yellow"}]

# لو ضيف فقط (ما يملك فندق)، نظف tags الضيف فقط
execute unless score @s hotel.owns matches 1.. if entity @s[tag=hotel_guest] run function hotel:lib/reset_guest_only
execute unless score @s hotel.owns matches 1.. if entity @s[tag=hotel_permanent] run function hotel:lib/reset_guest_only

# لو يملك فندقاً، مسح كامل
execute if score @s hotel.owns matches 1.. run function hotel:lib/do_reset_me
