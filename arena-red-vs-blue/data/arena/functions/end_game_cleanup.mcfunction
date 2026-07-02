# ================================================
# END GAME CLEANUP - teleport back, restore items
# ================================================

# Teleport all arena players to lobby
execute as @a[scores={player_team=1..2}] run gamemode survival @s
execute as @a[scores={player_team=1..2}] run tp @s 2478.60 67.43 2492.00

# Restore inventory from EnderItems
execute as @a[scores={player_team=1..2}] run clear @s
execute as @a[scores={player_team=1..2}] run data modify entity @s Inventory set from entity @s EnderItems

# Clear EnderItems (in case they had items there)
execute as @a[scores={player_team=1..2}] run data modify entity @s EnderItems set value []

# Remove from teams
execute as @a[scores={player_team=1..2}] run team leave @s

# Reset player_team score
execute as @a[scores={player_team=1..2}] run scoreboard players set @s player_team 0
execute as @a run scoreboard players set @s deaths 0

# Reset game state
scoreboard players set #red red_wins 0
scoreboard players set #blue blue_wins 0
scoreboard players set #round round_num 1
scoreboard players set #phase phase 0

# Hide sidebar
scoreboard objectives setdisplay sidebar

# Final message
tellraw @a [{"text":"\n✓ انتهت اللعبه! ارجعتم للوبي\n","color":"green","bold":true}]
playsound minecraft:ui.toast.challenge_complete master @a
