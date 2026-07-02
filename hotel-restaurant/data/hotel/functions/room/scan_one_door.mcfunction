# ============================================================
# فحص ماركر باب غرفة واحد
# @s = armor_stand (room_door)، at @s = موقع الباب
# يحافظ على hotel.door_state على الـ marker (0=مغلق، 1=مفتوح)
# لتجنب setblock متكرر كل تيك
# ============================================================

# انسخ pid و rid الخاصين بالباب لمتغيرات عامة (تستخدمها check_match)
scoreboard players operation #marker_pid hotel.sys = @s hotel.door_pid
scoreboard players operation #marker_rid hotel.sys = @s hotel.door_rid

# 0 = لا أحد يحمل المفتاح المطابق قريباً
scoreboard players set #door_unlocked hotel.sys 0

# افحص اللاعبين القريبين (3 بلوكات) الذين يحملون أي RoomKey
execute as @a[distance=..3,nbt={SelectedItem:{tag:{RoomKey:1b}}}] run function hotel:room/check_match

# انتقال إلى مفتوح: فقط لو الحالة الحالية مو مفتوح
execute if score #door_unlocked hotel.sys matches 1 unless score @s hotel.door_state matches 1 run function hotel:room/do_open
execute if score #door_unlocked hotel.sys matches 1 run scoreboard players set @s hotel.door_state 1

# انتقال إلى مغلق: فقط لو الحالة الحالية مو مغلق
execute if score #door_unlocked hotel.sys matches 0 unless score @s hotel.door_state matches 0 run function hotel:room/do_close
execute if score #door_unlocked hotel.sys matches 0 run scoreboard players set @s hotel.door_state 0
