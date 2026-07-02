# ================================================
# JOIN BLUE REAL - player is @s
# Now with DEBUG messages
# ================================================

tellraw @s [{"text":"[DEBUG] join_blue_real started for ","color":"gray"},{"selector":"@s","color":"yellow"}]

execute unless score @s player_team matches 1..2 run data modify entity @s EnderItems set from entity @s Inventory
execute unless score @s player_team matches 1..2 run clear @s

scoreboard players set @s player_team 2

team leave @s
team join blue @s

gamemode survival @s
scoreboard players set @s deaths 0

tellraw @s [{"text":"[DEBUG] About to give kit...","color":"gray"}]

function arena:random_kit

tellraw @s [{"text":"[DEBUG] Kit given, teleporting...","color":"gray"}]

tp @s 2446.00 72.31 2480.60

effect give @s minecraft:saturation 5 10
effect give @s minecraft:instant_health 1 5

tellraw @a [{"text":"🔵 ","color":"blue"},{"selector":"@s"},{"text":" انضم للفريق الأزرق","color":"white"}]
playsound minecraft:entity.player.levelup master @s

execute if entity @a[team=red] if entity @a[team=blue] run function arena:start_round

function arena:update_sidebar
