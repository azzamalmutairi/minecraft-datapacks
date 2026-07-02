# ================================================
# HANDLE DEATH - player @s just died during arena
# ================================================

# Reset their death counter
scoreboard players set @s deaths 0

# Change to spectator mode
gamemode spectator @s

# Announce death
tellraw @a [{"text":"☠ ","color":"dark_red"},{"selector":"@s"},{"text":" مات!","color":"red"}]
playsound minecraft:entity.lightning_bolt.thunder master @a 0.3 1

# Teleport to spectate a living teammate
execute if score @s player_team matches 1 at @r[team=red,gamemode=!spectator] run tp @s @r[team=red,gamemode=!spectator]
execute if score @s player_team matches 2 at @r[team=blue,gamemode=!spectator] run tp @s @r[team=blue,gamemode=!spectator]
