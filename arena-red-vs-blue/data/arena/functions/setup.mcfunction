# ================================================
# SETUP - runs once when datapack loads
# ================================================

# Scoreboards
scoreboard objectives add deaths deathCount
scoreboard objectives add arena_score dummy [{"text":"⚔ الأرينا ⚔","color":"gold","bold":true}]
scoreboard objectives add red_wins dummy
scoreboard objectives add blue_wins dummy
scoreboard objectives add round_num dummy
scoreboard objectives add phase dummy
scoreboard objectives add player_team dummy

# Init values
scoreboard players set #red red_wins 0
scoreboard players set #blue blue_wins 0
scoreboard players set #round round_num 1
scoreboard players set #phase phase 0

# Teams
team add red
team modify red color red
team modify red friendlyFire false
team modify red prefix [{"text":"[🔴] ","color":"red"}]
team modify red collisionRule pushOtherTeams

team add blue
team modify blue color blue
team modify blue friendlyFire false
team modify blue prefix [{"text":"[🔵] ","color":"blue"}]
team modify blue collisionRule pushOtherTeams

team add spec
team modify spec color gray
team modify spec prefix [{"text":"[👁] ","color":"gray"}]

# Always keep inventory (so kit doesn't drop on death)
gamerule keepInventory true

tellraw @a [{"text":"⚔ Arena v4 جاهز للعب ⚔","color":"gold","bold":true}]
