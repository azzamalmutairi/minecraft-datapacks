# ================================================
# RANDOM KIT - using scoreboard RNG (no predicates)
# Mixes gametime + player position for randomness
# ================================================

# Create scoreboard if not exists
scoreboard objectives add tmp_rng dummy
scoreboard players set #six tmp_rng 6

# Mix gametime + player X position + player Z position for randomness
execute store result score #rng tmp_rng run time query gametime
execute store result score #posx tmp_rng run data get entity @s Pos[0] 1
execute store result score #posz tmp_rng run data get entity @s Pos[2] 1
scoreboard players operation #rng tmp_rng += #posx tmp_rng
scoreboard players operation #rng tmp_rng += #posz tmp_rng

# Make sure it's positive (in case position is negative)
execute if score #rng tmp_rng matches ..-1 run scoreboard players operation #rng tmp_rng *= #neg tmp_rng
scoreboard players set #neg tmp_rng -1
execute if score #rng tmp_rng matches ..-1 run scoreboard players operation #rng tmp_rng *= #neg tmp_rng

# Modulo by 6, then add 1 to get 1-6
scoreboard players operation #rng tmp_rng %= #six tmp_rng
scoreboard players add #rng tmp_rng 1

# Debug: show selected kit number
tellraw @s [{"text":"[DEBUG] Kit #","color":"gray"},{"score":{"name":"#rng","objective":"tmp_rng"},"color":"yellow"}]

# Pick kit
execute if score #rng tmp_rng matches 1 run function arena:kit_sniper
execute if score #rng tmp_rng matches 2 run function arena:kit_rusher
execute if score #rng tmp_rng matches 3 run function arena:kit_soldier
execute if score #rng tmp_rng matches 4 run function arena:kit_demolition
execute if score #rng tmp_rng matches 5 run function arena:kit_ninja
execute if score #rng tmp_rng matches 6 run function arena:kit_elite
