# ================================================
# START ROUND - both teams have players, fight!
# ================================================

# Only start if not already started
execute unless score #phase phase matches 2 run scoreboard players set #phase phase 2
execute unless score #phase phase matches 2 run tellraw @a [{"text":"\n⚔ بدأ القتال ⚔\n","color":"yellow","bold":true}]
execute unless score #phase phase matches 2 run title @a title [{"text":"FIGHT!","color":"red","bold":true}]
execute unless score #phase phase matches 2 run playsound minecraft:entity.ender_dragon.growl master @a

function arena:update_sidebar
