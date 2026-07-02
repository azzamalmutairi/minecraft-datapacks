# ============================================================
# تفعيل ترخيص فندق - يحذف موظف البلدية ويعطي kit الفندق
# ============================================================

clear @s minecraft:paper{CustomModelData:501} 1

# احذف موظف البلدية التابع لهذا اللاعب (الأقرب ضمن 50 بلوك)
execute at @s run kill @e[type=villager,tag=hotel_mayor,distance=..50,limit=1]

# سلم الـ kit
function hotel:plot/give_hotel_kit

playsound minecraft:ui.toast.challenge_complete player @s ~ ~ ~ 1 1
particle minecraft:happy_villager ~ ~1 ~ 0.5 0.5 0.5 0.1 50
