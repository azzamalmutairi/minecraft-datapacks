# ============================================================
# Pre: @s = entity جديد بـ tag plot_pending، at @s
# يقرأ المالك الأقرب ويطبق plot_N
# ============================================================

# اقرأ hotel.owns من أقرب مالك (ضمن 100 بلوك)
execute store result score #target_plot hotel.sys run scoreboard players get @p[tag=hotel_owner,distance=..100,limit=1] hotel.owns

# إذا في مالك صحيح (1..50)، طبق plot_N
# tag_plot يحذف plot_pending تلقائياً، ويضيف plot_N
execute if score #target_plot hotel.sys matches 1..50 run function hotel:lib/tag_plot

# لو ما لقي مالك قريب (#target_plot = 0)، احذف plot_pending عشان ما يبقى يحاول
execute unless score #target_plot hotel.sys matches 1..50 run tag @s remove plot_pending
