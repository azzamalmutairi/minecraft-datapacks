# ============================================================
# يغلق الباب الحديدي في موقع @s (نصفه السفلي عند ~ ~ ~)
# يحافظ على facing+hinge بفحص الحالة (8 احتمالات)
# لا يعمل شيء لو مغلق أصلاً
# ============================================================

# north + left
execute if block ~ ~ ~ minecraft:iron_door[facing=north,hinge=left,half=lower,open=true] run setblock ~ ~1 ~ minecraft:iron_door[facing=north,hinge=left,half=upper,open=false,powered=false]
execute if block ~ ~ ~ minecraft:iron_door[facing=north,hinge=left,half=lower,open=true] run setblock ~ ~ ~ minecraft:iron_door[facing=north,hinge=left,half=lower,open=false,powered=false]

# north + right
execute if block ~ ~ ~ minecraft:iron_door[facing=north,hinge=right,half=lower,open=true] run setblock ~ ~1 ~ minecraft:iron_door[facing=north,hinge=right,half=upper,open=false,powered=false]
execute if block ~ ~ ~ minecraft:iron_door[facing=north,hinge=right,half=lower,open=true] run setblock ~ ~ ~ minecraft:iron_door[facing=north,hinge=right,half=lower,open=false,powered=false]

# south + left
execute if block ~ ~ ~ minecraft:iron_door[facing=south,hinge=left,half=lower,open=true] run setblock ~ ~1 ~ minecraft:iron_door[facing=south,hinge=left,half=upper,open=false,powered=false]
execute if block ~ ~ ~ minecraft:iron_door[facing=south,hinge=left,half=lower,open=true] run setblock ~ ~ ~ minecraft:iron_door[facing=south,hinge=left,half=lower,open=false,powered=false]

# south + right
execute if block ~ ~ ~ minecraft:iron_door[facing=south,hinge=right,half=lower,open=true] run setblock ~ ~1 ~ minecraft:iron_door[facing=south,hinge=right,half=upper,open=false,powered=false]
execute if block ~ ~ ~ minecraft:iron_door[facing=south,hinge=right,half=lower,open=true] run setblock ~ ~ ~ minecraft:iron_door[facing=south,hinge=right,half=lower,open=false,powered=false]

# east + left
execute if block ~ ~ ~ minecraft:iron_door[facing=east,hinge=left,half=lower,open=true] run setblock ~ ~1 ~ minecraft:iron_door[facing=east,hinge=left,half=upper,open=false,powered=false]
execute if block ~ ~ ~ minecraft:iron_door[facing=east,hinge=left,half=lower,open=true] run setblock ~ ~ ~ minecraft:iron_door[facing=east,hinge=left,half=lower,open=false,powered=false]

# east + right
execute if block ~ ~ ~ minecraft:iron_door[facing=east,hinge=right,half=lower,open=true] run setblock ~ ~1 ~ minecraft:iron_door[facing=east,hinge=right,half=upper,open=false,powered=false]
execute if block ~ ~ ~ minecraft:iron_door[facing=east,hinge=right,half=lower,open=true] run setblock ~ ~ ~ minecraft:iron_door[facing=east,hinge=right,half=lower,open=false,powered=false]

# west + left
execute if block ~ ~ ~ minecraft:iron_door[facing=west,hinge=left,half=lower,open=true] run setblock ~ ~1 ~ minecraft:iron_door[facing=west,hinge=left,half=upper,open=false,powered=false]
execute if block ~ ~ ~ minecraft:iron_door[facing=west,hinge=left,half=lower,open=true] run setblock ~ ~ ~ minecraft:iron_door[facing=west,hinge=left,half=lower,open=false,powered=false]

# west + right
execute if block ~ ~ ~ minecraft:iron_door[facing=west,hinge=right,half=lower,open=true] run setblock ~ ~1 ~ minecraft:iron_door[facing=west,hinge=right,half=upper,open=false,powered=false]
execute if block ~ ~ ~ minecraft:iron_door[facing=west,hinge=right,half=lower,open=true] run setblock ~ ~ ~ minecraft:iron_door[facing=west,hinge=right,half=lower,open=false,powered=false]
