# ============================================================
# تفعيل إيصال: حدد غرفة الخادم
# ============================================================

clear @s minecraft:paper{CustomModelData:604} 1

# تأكد إن اللاعب مالك (الـ do_spawn سيتحقق من hotel.owns)
execute unless score @s hotel.owns matches 1.. run tellraw @s [{"text":"⚠ ","color":"red"},{"text":"لا تملك أرضاً مسجلة","color":"yellow"}]
execute unless score @s hotel.owns matches 1.. run give @s minecraft:paper{display:{Name:"{\"text\":\"🚪 إيصال: حدد غرفة الخادم\",\"color\":\"light_purple\",\"italic\":false}"},CustomModelData:604,HideFlags:127} 1

execute if score @s hotel.owns matches 1.. at @s run function hotel:lib/do_spawn_housekeeper_home

playsound minecraft:entity.item.pickup player @s ~ ~ ~ 1 1.2
