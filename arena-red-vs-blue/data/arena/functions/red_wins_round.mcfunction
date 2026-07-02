# ================================================
# RED WINS ROUND
# ================================================

# Set phase to 3 (between rounds) to prevent double-count
scoreboard players set #phase phase 3

# Increment red wins
scoreboard players add #red red_wins 1

# Announce
tellraw @a [{"text":"\n🔴 الفريق الأحمر فاز بالجوله! 🔴\n","color":"red","bold":true}]
title @a title [{"text":"الأحمر فاز!","color":"red","bold":true}]
playsound minecraft:ui.toast.challenge_complete master @a

function arena:update_sidebar

# Check if red won the game (2 round wins)
execute if score #red red_wins matches 2.. run function arena:end_game_red

# Otherwise, prepare next round (after 5 second delay using schedule)
execute unless score #red red_wins matches 2.. run schedule function arena:next_round 5s
