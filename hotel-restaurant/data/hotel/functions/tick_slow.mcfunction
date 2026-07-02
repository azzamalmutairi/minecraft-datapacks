# ============================================================
# tick_slow - يشتغل كل ثانية
# ============================================================

scoreboard players set #t hotel.sys 0

# عد تنازلي لإقامة الضيوف المؤقتين
function hotel:room/timer

# عد تنازلي لخدمة الغرف (يرجع الخادم بعد انتهاء الوقت)
function hotel:service/tick

# دفع pending للمالكين اللي رجعوا online
function hotel:lib/pending_payout
