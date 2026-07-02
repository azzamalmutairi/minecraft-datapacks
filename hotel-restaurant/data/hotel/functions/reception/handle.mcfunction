# ============================================================
# كشف إيصالات الرسبشن - يشتغل كل تيك من tick.mcfunction
# ============================================================

# إيصال حجز مؤقت (CustomModelData:201)
execute as @a[nbt={Inventory:[{tag:{CustomModelData:201}}]}] at @s run function hotel:reception/give_temp

# عقد شراء غرفة دائمة (CustomModelData:202)
execute as @a[nbt={Inventory:[{tag:{CustomModelData:202}}]}] at @s run function hotel:reception/give_perm
