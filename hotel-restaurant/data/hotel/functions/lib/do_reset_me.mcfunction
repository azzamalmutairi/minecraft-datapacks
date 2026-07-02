# ============================================================
# مسح كامل لمالك فندق - يحذف entities فندقه + tags + scoreboards
# ============================================================

# انسخ رقم فندقه لـ #target_plot لاستخدامه في الـ dispatcher
scoreboard players operation #target_plot hotel.sys = @s hotel.owns

# امسح كل entities (villager + armor_stand) تابعة لـ plot_N
function hotel:lib/kill_my_plot

# صفّر pending للـ plot
function hotel:lib/clear_my_pending

# احذف tag owner_plot_N
tag @s remove owner_plot_1
tag @s remove owner_plot_2
tag @s remove owner_plot_3
tag @s remove owner_plot_4
tag @s remove owner_plot_5
tag @s remove owner_plot_6
tag @s remove owner_plot_7
tag @s remove owner_plot_8
tag @s remove owner_plot_9
tag @s remove owner_plot_10
tag @s remove owner_plot_11
tag @s remove owner_plot_12
tag @s remove owner_plot_13
tag @s remove owner_plot_14
tag @s remove owner_plot_15
tag @s remove owner_plot_16
tag @s remove owner_plot_17
tag @s remove owner_plot_18
tag @s remove owner_plot_19
tag @s remove owner_plot_20
tag @s remove owner_plot_21
tag @s remove owner_plot_22
tag @s remove owner_plot_23
tag @s remove owner_plot_24
tag @s remove owner_plot_25
tag @s remove owner_plot_26
tag @s remove owner_plot_27
tag @s remove owner_plot_28
tag @s remove owner_plot_29
tag @s remove owner_plot_30
tag @s remove owner_plot_31
tag @s remove owner_plot_32
tag @s remove owner_plot_33
tag @s remove owner_plot_34
tag @s remove owner_plot_35
tag @s remove owner_plot_36
tag @s remove owner_plot_37
tag @s remove owner_plot_38
tag @s remove owner_plot_39
tag @s remove owner_plot_40
tag @s remove owner_plot_41
tag @s remove owner_plot_42
tag @s remove owner_plot_43
tag @s remove owner_plot_44
tag @s remove owner_plot_45
tag @s remove owner_plot_46
tag @s remove owner_plot_47
tag @s remove owner_plot_48
tag @s remove owner_plot_49
tag @s remove owner_plot_50

# احذف tags اللاعب الأخرى
tag @s remove hotel_owner
tag @s remove hotel_guest
tag @s remove hotel_permanent
tag @s remove wand_active
tag @s remove bell_caller

# صفّر scoreboards الخاصة باللاعب
scoreboard players reset @s hotel.owns
scoreboard players reset @s hotel.wand_count
scoreboard players reset @s hotel.session
scoreboard players reset @s hotel.timer
scoreboard players reset @s hotel.payout
scoreboard players reset @s hotel.my_rooms
scoreboard players reset @s hotel.mark_done

# سحب كل عناصر النظام من اللاعب
clear @s minecraft:carrot_on_a_stick{CustomModelData:401}
clear @s minecraft:carrot_on_a_stick{CustomModelData:411}
clear @s minecraft:carrot_on_a_stick{CustomModelData:311}
clear @s minecraft:tripwire_hook{CustomModelData:301}
clear @s minecraft:tripwire_hook{CustomModelData:302}
clear @s minecraft:paper{CustomModelData:501}
clear @s minecraft:paper{CustomModelData:502}
clear @s minecraft:paper{CustomModelData:503}
clear @s minecraft:paper{CustomModelData:601}
clear @s minecraft:paper{CustomModelData:602}
clear @s minecraft:paper{CustomModelData:603}
clear @s minecraft:paper{CustomModelData:604}
clear @s minecraft:paper{CustomModelData:605}
clear @s minecraft:paper{CustomModelData:606}

tellraw @s [{"text":"━━━━━━━━━━━━━━━━━━━━━━","color":"yellow"}]
tellraw @s [{"text":"✓ تم مسح بيانات فندقك بالكامل","color":"green","bold":true}]
tellraw @s [{"text":"يمكنك الآن إعادة التأسيس بـ:","color":"aqua"}]
tellraw @s [{"text":"  /function hotel:plot/start","color":"gold"}]
tellraw @s [{"text":"ملاحظة: بلوكات lodestone القديمة لم تُحذف — حطّمها يدوياً","color":"gray"}]
tellraw @s [{"text":"━━━━━━━━━━━━━━━━━━━━━━","color":"yellow"}]

playsound minecraft:block.beacon.deactivate player @s ~ ~ ~ 1 1
