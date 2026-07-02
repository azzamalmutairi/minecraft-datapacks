# ============================================================
# إلغاء النظام بالكامل - يحذف كل القرويين والـ markers والأهداف
# ============================================================

# حذف القرويين والـ markers
kill @e[type=villager,tag=hotel_npc]
kill @e[type=armor_stand,tag=hotel_npc]
kill @e[type=armor_stand,tag=wand_corner]
kill @e[type=armor_stand,tag=room_door]

# إزالة tags اللاعبين
tag @a remove hotel_guest
tag @a remove hotel_permanent
tag @a remove hotel_owner
tag @a remove wand_active
tag @a remove bell_caller
tag @a remove owner_plot_1
tag @a remove owner_plot_2
tag @a remove owner_plot_3
tag @a remove owner_plot_4
tag @a remove owner_plot_5
tag @a remove owner_plot_6
tag @a remove owner_plot_7
tag @a remove owner_plot_8
tag @a remove owner_plot_9
tag @a remove owner_plot_10
tag @a remove owner_plot_11
tag @a remove owner_plot_12
tag @a remove owner_plot_13
tag @a remove owner_plot_14
tag @a remove owner_plot_15
tag @a remove owner_plot_16
tag @a remove owner_plot_17
tag @a remove owner_plot_18
tag @a remove owner_plot_19
tag @a remove owner_plot_20
tag @a remove owner_plot_21
tag @a remove owner_plot_22
tag @a remove owner_plot_23
tag @a remove owner_plot_24
tag @a remove owner_plot_25
tag @a remove owner_plot_26
tag @a remove owner_plot_27
tag @a remove owner_plot_28
tag @a remove owner_plot_29
tag @a remove owner_plot_30
tag @a remove owner_plot_31
tag @a remove owner_plot_32
tag @a remove owner_plot_33
tag @a remove owner_plot_34
tag @a remove owner_plot_35
tag @a remove owner_plot_36
tag @a remove owner_plot_37
tag @a remove owner_plot_38
tag @a remove owner_plot_39
tag @a remove owner_plot_40
tag @a remove owner_plot_41
tag @a remove owner_plot_42
tag @a remove owner_plot_43
tag @a remove owner_plot_44
tag @a remove owner_plot_45
tag @a remove owner_plot_46
tag @a remove owner_plot_47
tag @a remove owner_plot_48
tag @a remove owner_plot_49
tag @a remove owner_plot_50

# سحب المفاتيح والجرس والعصا
clear @a minecraft:tripwire_hook{CustomModelData:301}
clear @a minecraft:tripwire_hook{CustomModelData:302}
clear @a minecraft:carrot_on_a_stick{CustomModelData:311}
clear @a minecraft:carrot_on_a_stick{CustomModelData:401}
clear @a minecraft:carrot_on_a_stick{CustomModelData:411}

# حذف لوحات النقاط
scoreboard objectives remove hotel.sys
scoreboard objectives remove hotel.tickbuf
scoreboard objectives remove hotel.timer
scoreboard objectives remove hotel.owns
scoreboard objectives remove hotel.payout
scoreboard objectives remove hotel.svc_ttl
scoreboard objectives remove hotel.bell
scoreboard objectives remove hotel.pending
scoreboard objectives remove hotel.wand_count
scoreboard objectives remove hotel.session
scoreboard objectives remove hotel.my_rooms
scoreboard objectives remove hotel.door_pid
scoreboard objectives remove hotel.door_rid
scoreboard objectives remove hotel.held_pid
scoreboard objectives remove hotel.held_rid
scoreboard objectives remove hotel.match_plot
scoreboard objectives remove hotel.mark_done
scoreboard objectives remove hotel.door_state

tellraw @a [{"text":"━━━━━━━━━━━━━━━━━━━━━━","color":"red"}]
tellraw @a [{"text":"✓ تم إلغاء نظام الفنادق العامة بالكامل","color":"yellow"}]
tellraw @a [{"text":"  لإعادة التفعيل: /reload","color":"gray"}]
tellraw @a [{"text":"━━━━━━━━━━━━━━━━━━━━━━","color":"red"}]
