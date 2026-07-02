# ============================================================
# كشف إيصالات الخدمات (housekeeper 241-247 + waiter 211-220)
# يُستدعى كل تيك من tick.mcfunction
# عند وجود إيصال في جيب اللاعب → استبدله بالآيتم الحقيقي + قيّد السعر
# ============================================================

# ===== إيصالات النادل (211-220) =====
execute as @a[nbt={Inventory:[{tag:{CustomModelData:211}}]}] at @s run function hotel:service/redeem/211
execute as @a[nbt={Inventory:[{tag:{CustomModelData:212}}]}] at @s run function hotel:service/redeem/212
execute as @a[nbt={Inventory:[{tag:{CustomModelData:213}}]}] at @s run function hotel:service/redeem/213
execute as @a[nbt={Inventory:[{tag:{CustomModelData:214}}]}] at @s run function hotel:service/redeem/214
execute as @a[nbt={Inventory:[{tag:{CustomModelData:215}}]}] at @s run function hotel:service/redeem/215
execute as @a[nbt={Inventory:[{tag:{CustomModelData:216}}]}] at @s run function hotel:service/redeem/216
execute as @a[nbt={Inventory:[{tag:{CustomModelData:217}}]}] at @s run function hotel:service/redeem/217
execute as @a[nbt={Inventory:[{tag:{CustomModelData:218}}]}] at @s run function hotel:service/redeem/218
execute as @a[nbt={Inventory:[{tag:{CustomModelData:219}}]}] at @s run function hotel:service/redeem/219
execute as @a[nbt={Inventory:[{tag:{CustomModelData:220}}]}] at @s run function hotel:service/redeem/220

# ===== إيصالات خادم الغرف (241-247) =====
execute as @a[nbt={Inventory:[{tag:{CustomModelData:241}}]}] at @s run function hotel:service/redeem/241
execute as @a[nbt={Inventory:[{tag:{CustomModelData:242}}]}] at @s run function hotel:service/redeem/242
execute as @a[nbt={Inventory:[{tag:{CustomModelData:243}}]}] at @s run function hotel:service/redeem/243
execute as @a[nbt={Inventory:[{tag:{CustomModelData:244}}]}] at @s run function hotel:service/redeem/244
execute as @a[nbt={Inventory:[{tag:{CustomModelData:245}}]}] at @s run function hotel:service/redeem/245
execute as @a[nbt={Inventory:[{tag:{CustomModelData:246}}]}] at @s run function hotel:service/redeem/246
execute as @a[nbt={Inventory:[{tag:{CustomModelData:247}}]}] at @s run function hotel:service/redeem/247
