# ================================================
# JOIN RED - called from button command block
# ================================================

# DEBUG: announce who pressed
tellraw @a [{"text":"[DEBUG] Red button pressed, checking for player near 2475 66 2481...","color":"gray"}]

# Try to find the player near button and run real function
execute positioned 2475 66 2481 as @p[distance=..5] at @s run function arena:join_red_real

# If no player found, announce
execute positioned 2475 66 2481 unless entity @p[distance=..5] run tellraw @a [{"text":"[DEBUG] No player found near red button!","color":"red"}]
