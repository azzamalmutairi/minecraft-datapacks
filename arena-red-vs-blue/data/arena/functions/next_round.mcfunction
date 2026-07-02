# ================================================
# NEXT ROUND - revive everyone, give new kits
# ================================================

# Increment round number
scoreboard players add #round round_num 1

# Announce
tellraw @a [{"text":"\n📍 الجوله ","color":"yellow"},{"score":{"name":"#round","objective":"round_num"},"color":"yellow","bold":true},{"text":" تبدأ!\n","color":"yellow"}]
title @a title [{"score":{"name":"#round","objective":"round_num"},"color":"gold","bold":true}]
title @a subtitle [{"text":"الجوله جاهزه","color":"yellow"}]

# Revive all arena players (those with player_team 1 or 2)
# Red team players
execute as @a[scores={player_team=1}] run gamemode survival @s
execute as @a[scores={player_team=1}] run team join red @s
execute as @a[scores={player_team=1}] run clear @s
execute as @a[scores={player_team=1}] run function arena:random_kit
execute as @a[scores={player_team=1}] run tp @s 2518.7 72.39 2480.00
execute as @a[scores={player_team=1}] run effect give @s minecraft:saturation 5 10
execute as @a[scores={player_team=1}] run effect give @s minecraft:instant_health 1 5
execute as @a[scores={player_team=1}] run scoreboard players set @s deaths 0

# Blue team players
execute as @a[scores={player_team=2}] run gamemode survival @s
execute as @a[scores={player_team=2}] run team join blue @s
execute as @a[scores={player_team=2}] run clear @s
execute as @a[scores={player_team=2}] run function arena:random_kit
execute as @a[scores={player_team=2}] run tp @s 2446.00 72.31 2480.60
execute as @a[scores={player_team=2}] run effect give @s minecraft:saturation 5 10
execute as @a[scores={player_team=2}] run effect give @s minecraft:instant_health 1 5
execute as @a[scores={player_team=2}] run scoreboard players set @s deaths 0

# Set phase back to fighting
scoreboard players set #phase phase 2

playsound minecraft:entity.ender_dragon.growl master @a
function arena:update_sidebar
