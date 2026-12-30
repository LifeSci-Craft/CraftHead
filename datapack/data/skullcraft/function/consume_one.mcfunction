# 当前 executor = 待消耗的掉落物实体（每次仅减 1，不整组删除）
execute store result score #count skullcraft.tmp run data get entity @s Item.count
scoreboard players remove #count skullcraft.tmp 1
execute if score #count skullcraft.tmp matches ..0 run kill @s
execute if score #count skullcraft.tmp matches 1.. store result entity @s Item.count int 1 run scoreboard players get #count skullcraft.tmp
