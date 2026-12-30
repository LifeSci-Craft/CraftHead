# 每 tick 扫描地面"署名成书"（生存服中成书掉落物远少于凋灵骷髅头农场产物）
# 先用 if items 过滤物品类型，避免对所有掉落物序列化完整 NBT
execute as @e[type=item] if items entity @s contents minecraft:written_book if data entity @s Item.components."minecraft:written_book_content".title.raw at @s run function skullcraft:check_pair
