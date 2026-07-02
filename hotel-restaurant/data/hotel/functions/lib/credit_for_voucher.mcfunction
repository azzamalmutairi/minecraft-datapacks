# ============================================================
# يقيد قيمة الإيصال لمالك الـ NPC الأقرب
# Pre: @s = اللاعب، #amount hotel.sys = القيمة، NPC نوعه في #npc_type
#   #npc_type = 1 → بحث عن hotel_reception
#   #npc_type = 2 → بحث عن hotel_housekeeper
#   #npc_type = 3 → بحث عن hotel_waiter
# Post: #plot_N hotel.bank += #amount
# ============================================================

# اقرأ tag plot من الـ NPC الأقرب
scoreboard players set #target_plot hotel.sys 0
execute if score #npc_type hotel.sys matches 1 as @e[type=villager,tag=hotel_reception,sort=nearest,limit=1,distance=..8] run function hotel:lib/read_plot_from_self
execute if score #npc_type hotel.sys matches 2 as @e[type=villager,tag=hotel_housekeeper,sort=nearest,limit=1,distance=..8] run function hotel:lib/read_plot_from_self
execute if score #npc_type hotel.sys matches 3 as @e[type=villager,tag=hotel_waiter,sort=nearest,limit=1,distance=..8] run function hotel:lib/read_plot_from_self

# إذا لقينا بلوت صالح، قيد للرصيد
execute if score #target_plot hotel.sys matches 1..50 run function hotel:lib/pay_owner_dispatch
