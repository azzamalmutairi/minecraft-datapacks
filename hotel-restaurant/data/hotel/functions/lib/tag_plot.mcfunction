# ============================================================
# Dispatcher: يضع tag plot_N على أي كيان بـ tag plot_pending
# يستدعى بعد summon NPC/marker بـ tag plot_pending
# Pre: #target_plot hotel.sys = رقم البلوت المطلوب (1..50)
# ============================================================

execute if score #target_plot hotel.sys matches 1 run tag @e[tag=plot_pending] add plot_1
execute if score #target_plot hotel.sys matches 2 run tag @e[tag=plot_pending] add plot_2
execute if score #target_plot hotel.sys matches 3 run tag @e[tag=plot_pending] add plot_3
execute if score #target_plot hotel.sys matches 4 run tag @e[tag=plot_pending] add plot_4
execute if score #target_plot hotel.sys matches 5 run tag @e[tag=plot_pending] add plot_5
execute if score #target_plot hotel.sys matches 6 run tag @e[tag=plot_pending] add plot_6
execute if score #target_plot hotel.sys matches 7 run tag @e[tag=plot_pending] add plot_7
execute if score #target_plot hotel.sys matches 8 run tag @e[tag=plot_pending] add plot_8
execute if score #target_plot hotel.sys matches 9 run tag @e[tag=plot_pending] add plot_9
execute if score #target_plot hotel.sys matches 10 run tag @e[tag=plot_pending] add plot_10
execute if score #target_plot hotel.sys matches 11 run tag @e[tag=plot_pending] add plot_11
execute if score #target_plot hotel.sys matches 12 run tag @e[tag=plot_pending] add plot_12
execute if score #target_plot hotel.sys matches 13 run tag @e[tag=plot_pending] add plot_13
execute if score #target_plot hotel.sys matches 14 run tag @e[tag=plot_pending] add plot_14
execute if score #target_plot hotel.sys matches 15 run tag @e[tag=plot_pending] add plot_15
execute if score #target_plot hotel.sys matches 16 run tag @e[tag=plot_pending] add plot_16
execute if score #target_plot hotel.sys matches 17 run tag @e[tag=plot_pending] add plot_17
execute if score #target_plot hotel.sys matches 18 run tag @e[tag=plot_pending] add plot_18
execute if score #target_plot hotel.sys matches 19 run tag @e[tag=plot_pending] add plot_19
execute if score #target_plot hotel.sys matches 20 run tag @e[tag=plot_pending] add plot_20
execute if score #target_plot hotel.sys matches 21 run tag @e[tag=plot_pending] add plot_21
execute if score #target_plot hotel.sys matches 22 run tag @e[tag=plot_pending] add plot_22
execute if score #target_plot hotel.sys matches 23 run tag @e[tag=plot_pending] add plot_23
execute if score #target_plot hotel.sys matches 24 run tag @e[tag=plot_pending] add plot_24
execute if score #target_plot hotel.sys matches 25 run tag @e[tag=plot_pending] add plot_25
execute if score #target_plot hotel.sys matches 26 run tag @e[tag=plot_pending] add plot_26
execute if score #target_plot hotel.sys matches 27 run tag @e[tag=plot_pending] add plot_27
execute if score #target_plot hotel.sys matches 28 run tag @e[tag=plot_pending] add plot_28
execute if score #target_plot hotel.sys matches 29 run tag @e[tag=plot_pending] add plot_29
execute if score #target_plot hotel.sys matches 30 run tag @e[tag=plot_pending] add plot_30
execute if score #target_plot hotel.sys matches 31 run tag @e[tag=plot_pending] add plot_31
execute if score #target_plot hotel.sys matches 32 run tag @e[tag=plot_pending] add plot_32
execute if score #target_plot hotel.sys matches 33 run tag @e[tag=plot_pending] add plot_33
execute if score #target_plot hotel.sys matches 34 run tag @e[tag=plot_pending] add plot_34
execute if score #target_plot hotel.sys matches 35 run tag @e[tag=plot_pending] add plot_35
execute if score #target_plot hotel.sys matches 36 run tag @e[tag=plot_pending] add plot_36
execute if score #target_plot hotel.sys matches 37 run tag @e[tag=plot_pending] add plot_37
execute if score #target_plot hotel.sys matches 38 run tag @e[tag=plot_pending] add plot_38
execute if score #target_plot hotel.sys matches 39 run tag @e[tag=plot_pending] add plot_39
execute if score #target_plot hotel.sys matches 40 run tag @e[tag=plot_pending] add plot_40
execute if score #target_plot hotel.sys matches 41 run tag @e[tag=plot_pending] add plot_41
execute if score #target_plot hotel.sys matches 42 run tag @e[tag=plot_pending] add plot_42
execute if score #target_plot hotel.sys matches 43 run tag @e[tag=plot_pending] add plot_43
execute if score #target_plot hotel.sys matches 44 run tag @e[tag=plot_pending] add plot_44
execute if score #target_plot hotel.sys matches 45 run tag @e[tag=plot_pending] add plot_45
execute if score #target_plot hotel.sys matches 46 run tag @e[tag=plot_pending] add plot_46
execute if score #target_plot hotel.sys matches 47 run tag @e[tag=plot_pending] add plot_47
execute if score #target_plot hotel.sys matches 48 run tag @e[tag=plot_pending] add plot_48
execute if score #target_plot hotel.sys matches 49 run tag @e[tag=plot_pending] add plot_49
execute if score #target_plot hotel.sys matches 50 run tag @e[tag=plot_pending] add plot_50

# إزالة tag المؤقت
tag @e[tag=plot_pending] remove plot_pending
