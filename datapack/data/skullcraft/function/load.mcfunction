# 初始化计分板（用于安全扣减堆叠数量与判断生成结果）并播报加载提示
scoreboard objectives add skullcraft.tmp dummy
tellraw @a {"text":"[SkullCraft] 已加载：凋零骷髅头 + 署名成书 = 玩家头颅","color":"green"}
