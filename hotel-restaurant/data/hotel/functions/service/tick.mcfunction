# ============================================================
# تيك خدمة الغرف - يشتغل كل ثانية من tick_slow
# يُنقص TTL وإذا وصل صفر يرجع الخادم لموقعه
# ============================================================

# نقّص TTL لكل الخدّام النشطين
scoreboard players remove @e[type=villager,tag=hotel_housekeeper,scores={hotel.svc_ttl=1..}] hotel.svc_ttl 1

# الخدّام الذين انتهى وقتهم (TTL = 0 وكانوا في خدمة) → ارجعهم
execute as @e[type=villager,tag=hotel_housekeeper,scores={hotel.svc_ttl=0..0}] at @s run function hotel:service/end_service
