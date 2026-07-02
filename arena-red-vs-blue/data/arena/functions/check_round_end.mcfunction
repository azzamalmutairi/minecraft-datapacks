# ================================================
# CHECK ROUND END
# Round ends when one team has 0 alive (non-spectator) players
# ================================================

# Only check if phase = 2 (fighting)
execute if score #phase phase matches 2 unless entity @a[team=red,gamemode=!spectator] if entity @a[team=blue,gamemode=!spectator] run function arena:blue_wins_round
execute if score #phase phase matches 2 unless entity @a[team=blue,gamemode=!spectator] if entity @a[team=red,gamemode=!spectator] run function arena:red_wins_round
