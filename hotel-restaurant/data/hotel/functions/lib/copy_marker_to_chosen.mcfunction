# ============================================================
# نسخ pid + rid من ماركر باب الغرفة إلى المتغيرات العامة
# @s = ماركر room_door
# ============================================================

scoreboard players operation #chosen_pid hotel.sys = @s hotel.door_pid
scoreboard players operation #chosen_rid hotel.sys = @s hotel.door_rid
