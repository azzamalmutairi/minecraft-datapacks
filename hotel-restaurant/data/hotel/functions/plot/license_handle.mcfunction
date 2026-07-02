# ============================================================
# كشف تراخيص البلدية في يد اللاعب - يحول الترخيص لـ kit
# ============================================================

execute as @a[nbt={Inventory:[{tag:{CustomModelData:501}}]}] at @s run function hotel:plot/redeem_license_hotel
execute as @a[nbt={Inventory:[{tag:{CustomModelData:502}}]}] at @s run function hotel:plot/redeem_license_restaurant
execute as @a[nbt={Inventory:[{tag:{CustomModelData:503}}]}] at @s run function hotel:plot/redeem_license_tourism
