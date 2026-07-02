# ============================================================
# تحميل النظام - يشتغل مرة عند تحميل الداتا باك
# نظام public server متعدد الفنادق (حتى 50 plot)
# ============================================================

# لوحات النظام
scoreboard objectives add hotel.sys dummy
scoreboard objectives add hotel.tickbuf dummy

# لوحات اللاعب
scoreboard objectives add hotel.timer dummy {"text":"الوقت المتبقي (ثانية)","color":"gold"}
scoreboard objectives add hotel.owns dummy {"text":"رقم فندقك","color":"aqua"}
scoreboard objectives add hotel.payout dummy

# عداد خدمة الغرف (TTL = ثواني تبقت لخادم الغرف عند الضيف)
scoreboard objectives add hotel.svc_ttl dummy

# كشف استخدام جرس الخدمة (carrot on a stick)
scoreboard objectives add hotel.bell minecraft.used:minecraft.carrot_on_a_stick

# objectives جديدة لنظام العصا والمالك
scoreboard objectives add hotel.wand_count dummy {"text":"عداد الزوايا","color":"gold"}
scoreboard objectives add hotel.session dummy
scoreboard objectives add hotel.pending dummy

# objectives نظام الغرف الجديد (مفاتيح + أبواب حديد)
scoreboard objectives add hotel.my_rooms dummy {"text":"غرف فندقي","color":"aqua"}
scoreboard objectives add hotel.door_pid dummy
scoreboard objectives add hotel.door_rid dummy
scoreboard objectives add hotel.held_pid dummy
scoreboard objectives add hotel.held_rid dummy
scoreboard objectives add hotel.match_plot dummy
scoreboard objectives add hotel.mark_done dummy
scoreboard objectives add hotel.door_state dummy

# تهيئة العداد العام والـ next_plot
scoreboard players add #t hotel.sys 0
scoreboard players add #next_plot hotel.sys 0

tellraw @a [{"text":"[فندق ","color":"gold"},{"text":"المدينة","color":"yellow"},{"text":"] ","color":"gold"},{"text":"نظام الفنادق العامة جاهز ✓","color":"green"}]
tellraw @a [{"text":"  /function hotel:plot/start ","color":"aqua"},{"text":"- ابدأ تأسيس فندق","color":"gray"}]
tellraw @a [{"text":"  /function hotel:help ","color":"aqua"},{"text":"- قائمة الأوامر","color":"gray"}]
