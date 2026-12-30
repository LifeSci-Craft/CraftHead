# 当前 executor = 署名成书掉落物，位置在其自身
# 直接以 title 复合标签作为宏源（不再经 read_book 二次拼接，避免引号注入）
# 仅当生成头颅成功时才播放音效、粒子并消耗各 1 个原料
scoreboard players set #ok skullcraft.tmp 0
function skullcraft:summon_head with entity @s Item.components."minecraft:written_book_content".title
execute if score #ok skullcraft.tmp matches 1 run playsound minecraft:block.anvil.use block @a ~ ~ ~ 1 1.5
execute if score #ok skullcraft.tmp matches 1 run particle minecraft:soul_fire_flame ~ ~0.3 ~ 0.2 0.2 0.2 0.02 20
execute if score #ok skullcraft.tmp matches 1 run function skullcraft:consume_one
execute if score #ok skullcraft.tmp matches 1 as @e[type=item,tag=skullcraft.skull_here,distance=..1.5,limit=1,sort=nearest] run function skullcraft:consume_one
