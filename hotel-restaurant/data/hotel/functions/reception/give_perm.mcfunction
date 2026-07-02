# ============================================================
# تنفيذ شراء غرفة دائمة - يستدعى تلقائياً عندما يستلم اللاعب العقد
# @s = اللاعب، يعطيه مفتاح Master لكل غرف الفندق
# ============================================================

# قيد قيمة العضوية الدائمة لمالك الفندق (50E)
scoreboard players set #amount hotel.sys 50
scoreboard players set #npc_type hotel.sys 1
function hotel:lib/credit_for_voucher

# سحب العقد
clear @s minecraft:paper{CustomModelData:202} 1

# منح العضوية الدائمة (تلغي tag الحجز المؤقت)
tag @s remove hotel_guest
tag @s add hotel_permanent
scoreboard players reset @s hotel.timer

# اعطه مفتاح Master للفندق #target_plot
function hotel:lib/give_master_key

# منح جرس الخدمة الذهبي (دائم)
give @s minecraft:carrot_on_a_stick{display:{Name:"{\"text\":\"🛎 جرس خدمة (دائم)\",\"color\":\"light_purple\",\"italic\":false,\"bold\":true}",Lore:["{\"text\":\"اضغط بزر يمين لاستدعاء خادم الغرف\",\"color\":\"gray\",\"italic\":false}","{\"text\":\"عضوية مدى الحياة\",\"color\":\"gold\",\"italic\":false}"]},CustomModelData:311,HideFlags:127,Enchantments:[{id:"minecraft:unbreaking",lvl:1s}]} 1

# رسائل احتفالية
tellraw @s [{"text":"━━━━━━━━━━━━━━━━━━━━━━","color":"light_purple"}]
tellraw @s [{"text":"⭐ مرحباً بك في عائلة الفندق! ⭐","color":"gold","bold":true}]
tellraw @s [{"text":"تم تسجيلك كعضو دائم","color":"light_purple"}]
tellraw @s [{"text":"معك مفتاح Master يفتح جميع غرف فندق رقم ","color":"aqua"},{"score":{"name":"#target_plot","objective":"hotel.sys"},"color":"yellow","bold":true}]
tellraw @s [{"text":"━━━━━━━━━━━━━━━━━━━━━━","color":"light_purple"}]

# مؤثرات احتفالية
playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
particle minecraft:totem_of_undying ~ ~1 ~ 0.5 1 0.5 0.3 80
