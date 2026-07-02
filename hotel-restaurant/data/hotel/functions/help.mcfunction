# ============================================================
# قائمة أوامر نظام الفنادق العامة (Public Server) — نظام العصا
# ============================================================

tellraw @s [{"text":"━━━━━━━━━━━━━━━━━━━━━━━━━━━━","color":"gold"}]
tellraw @s [{"text":"     فندق ومطعم المدينة — Public Server","color":"gold","bold":true}]
tellraw @s [{"text":"━━━━━━━━━━━━━━━━━━━━━━━━━━━━","color":"gold"}]

tellraw @s [{"text":"\n🪄 تأسيس فندق جديد:","color":"yellow","bold":true}]
tellraw @s [{"text":"  /function hotel:plot/start","color":"aqua"},{"text":"      - احصل على عصا التخطيط","color":"gray"}]
tellraw @s [{"text":"   ↪ اضرب يمين 4 مرات على أركان أرضك","color":"gray"}]
tellraw @s [{"text":"  /function hotel:plot/finalize","color":"aqua"},{"text":"   - أكمل التسجيل (قف في النص)","color":"gray"}]
tellraw @s [{"text":"  /function hotel:plot/cancel","color":"aqua"},{"text":"     - إلغاء الجلسة الحالية","color":"gray"}]
tellraw @s [{"text":"  /function hotel:plot/undo","color":"aqua"},{"text":"        - تراجع عن آخر زاوية","color":"gray"}]
tellraw @s [{"text":"   ↪ اشترِ من موظف البلدية ترخيص فندق (1 زمرد)","color":"gray"}]
tellraw @s [{"text":"   ↪ ستحصل على kit إيصالات الفندق","color":"gray"}]

tellraw @s [{"text":"\n📋 الـ kit (بيضتان + إيصال + عصا):","color":"yellow","bold":true}]
tellraw @s [{"text":"  🥚 بيضات: ضع الرسبشن + خادم الغرف بالـ right-click","color":"gray"}]
tellraw @s [{"text":"  📃 إيصال 604: قف بغرفة الخادم ← يُستهلك تلقائياً","color":"gray"}]
tellraw @s [{"text":"  🚪 عصا 411: قف أمام باب حديد واضغط يمين لتسجيله كغرفة","color":"gray"}]

tellraw @s [{"text":"\n🔑 نظام الغرف:","color":"yellow","bold":true}]
tellraw @s [{"text":"  • كل باب حديد تُسجّله بالعصا → غرفة برقم خاص","color":"gray"}]
tellraw @s [{"text":"  • الرسبشن (10E) يعطي مفتاح غرفة عشوائية للضيف","color":"gray"}]
tellraw @s [{"text":"  • العضوية الدائمة (50E) تعطي مفتاح Master لكل غرف الفندق","color":"gray"}]
tellraw @s [{"text":"  • الباب يفتح تلقائياً عند اقتراب حامل المفتاح المطابق","color":"gray"}]
tellraw @s [{"text":"  /function hotel:room/unmark_door","color":"aqua"},{"text":" - إلغاء غرفة قريبة","color":"gray"}]

tellraw @s [{"text":"\n💰 الدخل:","color":"yellow","bold":true}]
tellraw @s [{"text":"  الفلوس تأتيك تلقائياً في الانفنتوري","color":"green"}]
tellraw @s [{"text":"  لو كنت offline، تتجمع وتُسلّم عند دخولك","color":"gray"}]

tellraw @s [{"text":"\n🔄 إعادة التجربة:","color":"yellow","bold":true}]
tellraw @s [{"text":"  /function hotel:reset_me","color":"aqua"},{"text":"            - امسح بياناتي وفندقي","color":"gray"}]

tellraw @s [{"text":"\n👤 إدارة الضيوف (للأدمن):","color":"yellow","bold":true}]
tellraw @s [{"text":"  /tag <player> add hotel_guest","color":"aqua"},{"text":"     - منح حجز","color":"gray"}]
tellraw @s [{"text":"  /tag <player> add hotel_permanent","color":"aqua"},{"text":" - عضوية دائمة","color":"gray"}]

tellraw @s [{"text":"\n⚙ إدارة النظام:","color":"yellow","bold":true}]
tellraw @s [{"text":"  /function hotel:uninstall","color":"aqua"},{"text":"            - إلغاء النظام","color":"gray"}]

tellraw @s [{"text":"━━━━━━━━━━━━━━━━━━━━━━━━━━━━","color":"gold"}]
