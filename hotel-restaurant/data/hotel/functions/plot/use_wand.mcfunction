# ============================================================
# ضربة بعصا التخطيط - يحط lodestone + corner marker
# Pre: @s = اللاعب صاحب الجلسة، at @s
# ============================================================

# صفّر counter الجرس
scoreboard players set @s hotel.bell 0

# زد عداد الضربات
scoreboard players add @s hotel.wand_count 1

# لو وصل 5 أو أكثر، تجاهل (احتياط)
execute if score @s hotel.wand_count matches 5.. run scoreboard players set @s hotel.wand_count 4
execute if score @s hotel.wand_count matches 5.. run tellraw @s [{"text":"⚠ تم تحديد 4 زوايا بالفعل، نفذ /function hotel:plot/finalize","color":"yellow"}]

# حط lodestone تحت رجل اللاعب (~ ~-1 ~)
setblock ~ ~-1 ~ minecraft:lodestone replace

# حط armor_stand مخفي فوقها كـ corner marker مربوط بـ session اللاعب
summon minecraft:armor_stand ~ ~-0.5 ~ {Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b,Tags:["wand_corner","wand_corner_pending"]}
scoreboard players operation @e[type=armor_stand,tag=wand_corner_pending,limit=1] hotel.session = @s hotel.session
scoreboard players operation @e[type=armor_stand,tag=wand_corner_pending,limit=1] hotel.wand_count = @s hotel.wand_count
tag @e[type=armor_stand,tag=wand_corner_pending] remove wand_corner_pending

# مؤثرات
playsound minecraft:block.amethyst_block.chime player @s ~ ~ ~ 1 1.4
particle minecraft:end_rod ~ ~1 ~ 0.3 0.5 0.3 0.05 30

# رسالة عداد
execute if score @s hotel.wand_count matches 1 run tellraw @s [{"text":"✓ ","color":"green"},{"text":"الزاوية 1 من 4","color":"aqua"},{"text":" — تبقى 3","color":"gray"}]
execute if score @s hotel.wand_count matches 2 run tellraw @s [{"text":"✓ ","color":"green"},{"text":"الزاوية 2 من 4","color":"aqua"},{"text":" — تبقى 2","color":"gray"}]
execute if score @s hotel.wand_count matches 3 run tellraw @s [{"text":"✓ ","color":"green"},{"text":"الزاوية 3 من 4","color":"aqua"},{"text":" — تبقى 1","color":"gray"}]
execute if score @s hotel.wand_count matches 4 run tellraw @s [{"text":"✓ ","color":"green"},{"text":"الزاوية 4 من 4 ✓","color":"aqua","bold":true}]
execute if score @s hotel.wand_count matches 4 run tellraw @s [{"text":"ادخل وسط أرضك ونفذ ","color":"yellow"},{"text":"/function hotel:plot/finalize","color":"aqua"}]
