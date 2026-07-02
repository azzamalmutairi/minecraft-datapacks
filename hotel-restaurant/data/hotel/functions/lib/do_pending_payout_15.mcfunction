# ============================================================
# Plot 15 pending payout — يصرف المتراكم للمالك
# Pre: @s = اللاعب المالك للبلوت 15
# ============================================================

scoreboard players operation @s hotel.payout += #plot_15 hotel.pending
scoreboard players operation #amount hotel.sys = #plot_15 hotel.pending
scoreboard players set #plot_15 hotel.pending 0
function hotel:lib/payout_loop

tellraw @s [{"text":"💰 ","color":"green"},{"text":"+","color":"green"},{"score":{"name":"#amount","objective":"hotel.sys"},"color":"yellow","bold":true},{"text":" زمرد","color":"green"},{"text":" (متراكم من فندقك)","color":"gray"}]
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.5 1.5
