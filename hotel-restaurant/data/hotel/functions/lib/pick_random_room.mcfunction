# ============================================================
# Dispatcher: يختار غرفة عشوائية من الفندق #target_plot
# Pre: #target_plot hotel.sys = N (1..50)
# Post: #chosen_pid + #chosen_rid يحملان بيانات الغرفة
#       #chosen_pid = 0 لو ما في غرف مسجلة
# ============================================================

scoreboard players set #chosen_pid hotel.sys 0
scoreboard players set #chosen_rid hotel.sys 0

execute if score #target_plot hotel.sys matches 1 as @e[type=armor_stand,tag=room_door,tag=plot_1,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 2 as @e[type=armor_stand,tag=room_door,tag=plot_2,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 3 as @e[type=armor_stand,tag=room_door,tag=plot_3,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 4 as @e[type=armor_stand,tag=room_door,tag=plot_4,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 5 as @e[type=armor_stand,tag=room_door,tag=plot_5,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 6 as @e[type=armor_stand,tag=room_door,tag=plot_6,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 7 as @e[type=armor_stand,tag=room_door,tag=plot_7,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 8 as @e[type=armor_stand,tag=room_door,tag=plot_8,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 9 as @e[type=armor_stand,tag=room_door,tag=plot_9,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 10 as @e[type=armor_stand,tag=room_door,tag=plot_10,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 11 as @e[type=armor_stand,tag=room_door,tag=plot_11,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 12 as @e[type=armor_stand,tag=room_door,tag=plot_12,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 13 as @e[type=armor_stand,tag=room_door,tag=plot_13,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 14 as @e[type=armor_stand,tag=room_door,tag=plot_14,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 15 as @e[type=armor_stand,tag=room_door,tag=plot_15,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 16 as @e[type=armor_stand,tag=room_door,tag=plot_16,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 17 as @e[type=armor_stand,tag=room_door,tag=plot_17,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 18 as @e[type=armor_stand,tag=room_door,tag=plot_18,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 19 as @e[type=armor_stand,tag=room_door,tag=plot_19,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 20 as @e[type=armor_stand,tag=room_door,tag=plot_20,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 21 as @e[type=armor_stand,tag=room_door,tag=plot_21,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 22 as @e[type=armor_stand,tag=room_door,tag=plot_22,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 23 as @e[type=armor_stand,tag=room_door,tag=plot_23,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 24 as @e[type=armor_stand,tag=room_door,tag=plot_24,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 25 as @e[type=armor_stand,tag=room_door,tag=plot_25,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 26 as @e[type=armor_stand,tag=room_door,tag=plot_26,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 27 as @e[type=armor_stand,tag=room_door,tag=plot_27,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 28 as @e[type=armor_stand,tag=room_door,tag=plot_28,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 29 as @e[type=armor_stand,tag=room_door,tag=plot_29,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 30 as @e[type=armor_stand,tag=room_door,tag=plot_30,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 31 as @e[type=armor_stand,tag=room_door,tag=plot_31,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 32 as @e[type=armor_stand,tag=room_door,tag=plot_32,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 33 as @e[type=armor_stand,tag=room_door,tag=plot_33,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 34 as @e[type=armor_stand,tag=room_door,tag=plot_34,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 35 as @e[type=armor_stand,tag=room_door,tag=plot_35,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 36 as @e[type=armor_stand,tag=room_door,tag=plot_36,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 37 as @e[type=armor_stand,tag=room_door,tag=plot_37,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 38 as @e[type=armor_stand,tag=room_door,tag=plot_38,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 39 as @e[type=armor_stand,tag=room_door,tag=plot_39,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 40 as @e[type=armor_stand,tag=room_door,tag=plot_40,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 41 as @e[type=armor_stand,tag=room_door,tag=plot_41,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 42 as @e[type=armor_stand,tag=room_door,tag=plot_42,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 43 as @e[type=armor_stand,tag=room_door,tag=plot_43,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 44 as @e[type=armor_stand,tag=room_door,tag=plot_44,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 45 as @e[type=armor_stand,tag=room_door,tag=plot_45,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 46 as @e[type=armor_stand,tag=room_door,tag=plot_46,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 47 as @e[type=armor_stand,tag=room_door,tag=plot_47,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 48 as @e[type=armor_stand,tag=room_door,tag=plot_48,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 49 as @e[type=armor_stand,tag=room_door,tag=plot_49,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
execute if score #target_plot hotel.sys matches 50 as @e[type=armor_stand,tag=room_door,tag=plot_50,sort=random,limit=1] run function hotel:lib/copy_marker_to_chosen
