# ================================================
# RESET - emergency reset, restore all players
# Run: /function arena:reset
# ================================================

# Restore inventories for all arena players
execute as @a[scores={player_team=1..2}] run clear @s
execute as @a[scores={player_team=1..2}] run data modify entity @s Inventory set from entity @s EnderItems
execute as @a[scores={player_team=1..2}] run data modify entity @s EnderItems set value []
execute as @a[scores={player_team=1..2}] run gamemode survival @s
execute as @a[scores={player_team=1..2}] run team leave @s
execute as @a[scores={player_team=1..2}] run tp @s 2478.60 67.43 2492.00
execute as @a[scores={player_team=1..2}] run scoreboard players set @s player_team 0

execute as @a run scoreboard players set @s deaths 0

# Reset game state
scoreboard players set #red red_wins 0
scoreboard players set #blue blue_wins 0
scoreboard players set #round round_num 1
scoreboard players set #phase phase 0

scoreboard objectives setdisplay sidebar

tellraw @a [{"text":"⚠ الأرينا أعيد ضبطها","color":"yellow","bold":true}]
