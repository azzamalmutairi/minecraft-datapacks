# ============================================================
# بدء جلسة تخطيط أرض جديدة - يعطي اللاعب عصا التخطيط
# ============================================================

# لو عنده عصا مسبقاً، رفض
execute if entity @s[tag=wand_active] run tellraw @s [{"text":"⚠ ","color":"red"},{"text":"لديك جلسة تخطيط نشطة بالفعل. أكملها أو نفذ /function hotel:plot/cancel","color":"yellow"}]
execute if entity @s[tag=wand_active] run scoreboard players set #_abort hotel.sys 1

# لو عنده فندق أصلاً، رفض
execute unless score #_abort hotel.sys matches 1 if score @s hotel.owns matches 1.. run tellraw @s [{"text":"⚠ ","color":"red"},{"text":"تملك فندقاً بالفعل (رقم ","color":"yellow"},{"score":{"name":"@s","objective":"hotel.owns"},"color":"aqua"},{"text":")","color":"yellow"}]
execute unless score #_abort hotel.sys matches 1 if score @s hotel.owns matches 1.. run scoreboard players set #_abort hotel.sys 1

# تفعيل الجلسة
execute unless score #_abort hotel.sys matches 1 run tag @s add wand_active
execute unless score #_abort hotel.sys matches 1 run scoreboard players set @s hotel.wand_count 0
execute unless score #_abort hotel.sys matches 1 run scoreboard players add #_session hotel.sys 1
execute unless score #_abort hotel.sys matches 1 run scoreboard players operation @s hotel.session = #_session hotel.sys

# إعطاء العصا
execute unless score #_abort hotel.sys matches 1 run give @s minecraft:carrot_on_a_stick{display:{Name:"{\"text\":\"🪄 عصا تأسيس فندق\",\"color\":\"gold\",\"italic\":false,\"bold\":true}",Lore:["{\"text\":\"اضغط زر يمين على الأرض في 4 أركان فندقك\",\"color\":\"gray\",\"italic\":false}","{\"text\":\"ستظهر بلوكة سحرية (lodestone) عند كل ضربة\",\"color\":\"gray\",\"italic\":false}","{\"text\":\"بعد الزاوية الرابعة، يظهر موظف البلدية\",\"color\":\"yellow\",\"italic\":false}"]},CustomModelData:401,HideFlags:127,Enchantments:[{id:"minecraft:unbreaking",lvl:1s}]} 1

execute unless score #_abort hotel.sys matches 1 run tellraw @s [{"text":"━━━━━━━━━━━━━━━━━━━━━━","color":"gold"}]
execute unless score #_abort hotel.sys matches 1 run tellraw @s [{"text":"🪄 ","color":"gold"},{"text":"بدأت جلسة تخطيط أرض جديدة","color":"green","bold":true}]
execute unless score #_abort hotel.sys matches 1 run tellraw @s [{"text":"ضع 4 زوايا أرضك بضرب يمين على البلوكات","color":"aqua"}]
execute unless score #_abort hotel.sys matches 1 run tellraw @s [{"text":"━━━━━━━━━━━━━━━━━━━━━━","color":"gold"}]
execute unless score #_abort hotel.sys matches 1 at @s run playsound minecraft:block.beacon.activate player @s ~ ~ ~ 1 1.2

scoreboard players reset #_abort hotel.sys
