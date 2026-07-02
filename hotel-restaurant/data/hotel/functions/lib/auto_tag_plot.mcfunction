# ============================================================
# يطبق plot_N على أي entity جديد بـ tag plot_pending
# يأخذ #target_plot من أقرب hotel_owner (اللاعب الذي ولد البيضة)
# يُستدعى من tick.mcfunction
# ============================================================

# لكل entity بـ plot_pending، at @s، استدعِ helper يقرأ المالك ويطبق
execute as @e[tag=plot_pending] at @s run function hotel:lib/do_auto_tag
