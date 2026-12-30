# 当前 executor = 含 title.raw 的署名成书掉落物，位置在其自身
# 在 1.5 格内标记凋零骷髅头；仅当确实存在目标头颅时才触发合成
execute as @e[type=item,distance=..1.5] if items entity @s contents minecraft:wither_skeleton_skull run tag @s add skullcraft.skull_here
execute if entity @e[type=item,tag=skullcraft.skull_here,distance=..1.5] run function skullcraft:do_merge
tag @e[type=item,tag=skullcraft.skull_here,distance=..1.5] remove skullcraft.skull_here
