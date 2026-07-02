# ================================================
# END GAME - RED TEAM WON
# ================================================

scoreboard players set #phase phase 4

# Announce winner in chat with player names
tellraw @a [{"text":"\n=========================\n","color":"gold"},{"text":"🏆 الفريق الأحمر فاز! 🏆\n","color":"red","bold":true},{"text":"=========================\n","color":"gold"}]

# List red team winners
tellraw @a [{"text":"الفائزون: ","color":"gold"}]
execute as @a[scores={player_team=1}] run tellraw @a [{"text":"  ⭐ ","color":"yellow"},{"selector":"@s","color":"red","bold":true},{"text":" فاز!","color":"white"}]

title @a title [{"text":"الأحمر فاز!","color":"red","bold":true}]
title @a subtitle [{"text":"🏆 بطل الأرينا 🏆","color":"gold"}]

# Fireworks
function arena:celebrate

# Wait then teleport everyone back to lobby and restore inventory
schedule function arena:end_game_cleanup 5s
