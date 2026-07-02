# ================================================
# BLUE WINS ROUND
# ================================================

scoreboard players set #phase phase 3
scoreboard players add #blue blue_wins 1

tellraw @a [{"text":"\n🔵 الفريق الأزرق فاز بالجوله! 🔵\n","color":"blue","bold":true}]
title @a title [{"text":"الأزرق فاز!","color":"blue","bold":true}]
playsound minecraft:ui.toast.challenge_complete master @a

function arena:update_sidebar

execute if score #blue blue_wins matches 2.. run function arena:end_game_blue
execute unless score #blue blue_wins matches 2.. run schedule function arena:next_round 5s
