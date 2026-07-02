# ============================================================
# مسح بيانات الضيف فقط (لو ما يملك فندقاً)
# ============================================================

tag @s remove hotel_guest
tag @s remove hotel_permanent
scoreboard players reset @s hotel.timer

clear @s minecraft:tripwire_hook{CustomModelData:301}
clear @s minecraft:tripwire_hook{CustomModelData:302}
clear @s minecraft:carrot_on_a_stick{CustomModelData:311}

tellraw @s [{"text":"✓ ","color":"green"},{"text":"تم مسح بيانات الضيف","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.7 0.8
