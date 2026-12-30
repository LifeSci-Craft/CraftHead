# 当前 executor = 署名成书掉落物，位置在其自身
# 宏参数 $(raw) = 书名的原始文本字符串
# 直接记录 summon 是否成功到 #ok skullcraft.tmp，避免非法书名吞掉原料
$execute store success score #ok skullcraft.tmp run summon item ~ ~ ~ {Item:{id:"minecraft:player_head",count:1,components:{"minecraft:profile":"$(raw)"}},PickupDelay:10s}
