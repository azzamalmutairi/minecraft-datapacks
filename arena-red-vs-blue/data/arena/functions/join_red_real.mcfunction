# ================================================
# JOIN RED REAL - player is @s
# Now with DEBUG messages
# ================================================

tellraw @s [{"text":"[DEBUG] join_red_real started for ","color":"gray"},{"selector":"@s","color":"yellow"}]

# Step 1: Save inventory to EnderItems (only if not already in arena)
execute unless score @s player_team matches 1..2 run data modify entity @s EnderItems set from entity @s Inventory
execute unless score @s player_team matches 1..2 run clear @s

# Step 2: Mark as red team
scoreboard players set @s player_team 1

# Step 3: Team
team leave @s
team join red @s

# Step 4: Survival mode
gamemode survival @s

# Step 5: Reset deaths
scoreboard players set @s deaths 0

tellraw @s [{"text":"[DEBUG] About to give kit...","color":"gray"}]

# Step 6: Give random kit
function arena:random_kit

tellraw @s [{"text":"[DEBUG] Kit given, teleporting...","color":"gray"}]

# Step 7: Teleport to red spawn
tp @s 2518.7 72.39 2480.00

# Step 8: Restore health
effect give @s minecraft:saturation 5 10
effect give @s minecraft:instant_health 1 5

# Step 9: Announce
tellraw @a [{"text":"🔴 ","color":"red"},{"selector":"@s"},{"text":" انضم للفريق الأحمر","color":"white"}]
playsound minecraft:entity.player.levelup master @s

# Step 10: Start round if both teams ready
execute if entity @a[team=red] if entity @a[team=blue] run function arena:start_round

# Step 11: Sidebar
function arena:update_sidebar
