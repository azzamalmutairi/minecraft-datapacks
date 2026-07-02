# ============================================================
# يفتح الباب الحديدي في موقع @s الحالي (نصفه السفلي عند ~ ~ ~)
# يحافظ على facing+hinge بفحص الحالة الحالية (8 احتمالات)
# لا يعمل شيء لو الباب مفتوح أصلاً (تجنب block updates متكررة)
# ============================================================

# north + left
execute if block ~ ~ ~ minecraft:iron_door[facing=north,hinge=left,half=lower,open=false] run setblock ~ ~1 ~ minecraft:iron_door[facing=north,hinge=left,half=upper,open=true,powered=true]
execute if block ~ ~ ~ minecraft:iron_door[facing=north,hinge=left,half=lower,open=false] run setblock ~ ~ ~ minecraft:iron_door[facing=north,hinge=left,half=lower,open=true,powered=true]

# north + right
execute if block ~ ~ ~ minecraft:iron_door[facing=north,hinge=right,half=lower,open=false] run setblock ~ ~1 ~ minecraft:iron_door[facing=north,hinge=right,half=upper,open=true,powered=true]
execute if block ~ ~ ~ minecraft:iron_door[facing=north,hinge=right,half=lower,open=false] run setblock ~ ~ ~ minecraft:iron_door[facing=north,hinge=right,half=lower,open=true,powered=true]

# south + left
execute if block ~ ~ ~ minecraft:iron_door[facing=south,hinge=left,half=lower,open=false] run setblock ~ ~1 ~ minecraft:iron_door[facing=south,hinge=left,half=upper,open=true,powered=true]
execute if block ~ ~ ~ minecraft:iron_door[facing=south,hinge=left,half=lower,open=false] run setblock ~ ~ ~ minecraft:iron_door[facing=south,hinge=left,half=lower,open=true,powered=true]

# south + right
execute if block ~ ~ ~ minecraft:iron_door[facing=south,hinge=right,half=lower,open=false] run setblock ~ ~1 ~ minecraft:iron_door[facing=south,hinge=right,half=upper,open=true,powered=true]
execute if block ~ ~ ~ minecraft:iron_door[facing=south,hinge=right,half=lower,open=false] run setblock ~ ~ ~ minecraft:iron_door[facing=south,hinge=right,half=lower,open=true,powered=true]

# east + left
execute if block ~ ~ ~ minecraft:iron_door[facing=east,hinge=left,half=lower,open=false] run setblock ~ ~1 ~ minecraft:iron_door[facing=east,hinge=left,half=upper,open=true,powered=true]
execute if block ~ ~ ~ minecraft:iron_door[facing=east,hinge=left,half=lower,open=false] run setblock ~ ~ ~ minecraft:iron_door[facing=east,hinge=left,half=lower,open=true,powered=true]

# east + right
execute if block ~ ~ ~ minecraft:iron_door[facing=east,hinge=right,half=lower,open=false] run setblock ~ ~1 ~ minecraft:iron_door[facing=east,hinge=right,half=upper,open=true,powered=true]
execute if block ~ ~ ~ minecraft:iron_door[facing=east,hinge=right,half=lower,open=false] run setblock ~ ~ ~ minecraft:iron_door[facing=east,hinge=right,half=lower,open=true,powered=true]

# west + left
execute if block ~ ~ ~ minecraft:iron_door[facing=west,hinge=left,half=lower,open=false] run setblock ~ ~1 ~ minecraft:iron_door[facing=west,hinge=left,half=upper,open=true,powered=true]
execute if block ~ ~ ~ minecraft:iron_door[facing=west,hinge=left,half=lower,open=false] run setblock ~ ~ ~ minecraft:iron_door[facing=west,hinge=left,half=lower,open=true,powered=true]

# west + right
execute if block ~ ~ ~ minecraft:iron_door[facing=west,hinge=right,half=lower,open=false] run setblock ~ ~1 ~ minecraft:iron_door[facing=west,hinge=right,half=upper,open=true,powered=true]
execute if block ~ ~ ~ minecraft:iron_door[facing=west,hinge=right,half=lower,open=false] run setblock ~ ~ ~ minecraft:iron_door[facing=west,hinge=right,half=lower,open=true,powered=true]
