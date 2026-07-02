# ================================================
# END GAME - BLUE TEAM WON
# ================================================

scoreboard players set #phase phase 4

tellraw @a [{"text":"\n=========================\n","color":"gold"},{"text":"🏆 الفريق الأزرق فاز! 🏆\n","color":"blue","bold":true},{"text":"=========================\n","color":"gold"}]

tellraw @a [{"text":"الفائزون: ","color":"gold"}]
execute as @a[scores={player_team=2}] run tellraw @a [{"text":"  ⭐ ","color":"yellow"},{"selector":"@s","color":"blue","bold":true},{"text":" فاز!","color":"white"}]

title @a title [{"text":"الأزرق فاز!","color":"blue","bold":true}]
title @a subtitle [{"text":"🏆 بطل الأرينا 🏆","color":"gold"}]

function arena:celebrate

schedule function arena:end_game_cleanup 5s
