# ============================================================
# tick - يشتغل كل تيك
# ============================================================

# 1) كشف الإيصالات في يد اللاعبين (حجز / خدمة / ترخيص / kit)
function hotel:reception/handle
function hotel:service/handle_voucher
function hotel:plot/license_handle
function hotel:kit/handle

# 1.5) معالجة entities جديدة (بيض مفقّس) - يطبق plot_N على plot_pending
function hotel:lib/auto_tag_plot

# 2) كشف ضربات العصا (carrot_on_a_stick CMD:401) للاعبين في جلسة تخطيط
execute as @a[tag=wand_active,scores={hotel.bell=1..},nbt={SelectedItem:{tag:{CustomModelData:401}}}] at @s run function hotel:plot/use_wand

# 3) كشف الجرس (carrot_on_a_stick CMD:311) للاعبين الضيوف فقط
execute as @a[scores={hotel.bell=1..},nbt={SelectedItem:{tag:{CustomModelData:311}}}] at @s run function hotel:service/detect_call

# 4) كشف عصا تحديد الغرف (carrot_on_a_stick CMD:411) - للمالكين
execute as @a[scores={hotel.bell=1..},nbt={SelectedItem:{tag:{CustomModelData:411}}}] at @s run function hotel:room/mark_door

# 5) فحص أبواب الغرف - فتح/إغلاق حسب حاملي المفاتيح القريبين
function hotel:room/scan_doors

# 6) تنظيف bell counter لكل لاعب (احتياط لو ما استدعى أي شيء)
scoreboard players set @a hotel.bell 0

# 7) العداد العام للأشياء البطيئة (كل ثانية)
scoreboard players add #t hotel.sys 1
execute if score #t hotel.sys matches 20.. run function hotel:tick_slow
