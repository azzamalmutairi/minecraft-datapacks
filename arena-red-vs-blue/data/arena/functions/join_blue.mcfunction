# ================================================
# JOIN BLUE - called from button command block
# ================================================

tellraw @a [{"text":"[DEBUG] Blue button pressed, checking for player near 2477 66 2481...","color":"gray"}]

execute positioned 2477 66 2481 as @p[distance=..5] at @s run function arena:join_blue_real

execute positioned 2477 66 2481 unless entity @p[distance=..5] run tellraw @a [{"text":"[DEBUG] No player found near blue button!","color":"red"}]
