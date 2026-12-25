# Общая проверка: находится ли @s в радиусе 28 бл. от цели (@s pc_ctarget) или её Сердца
scoreboard players set #near_ok pc_sys 0
scoreboard players operation #tid pc_sys = @s pc_ctarget
scoreboard players set #tcol pc_sys 0
execute as @a if score @s pc_id = #tid pc_sys run scoreboard players operation #tcol pc_sys = @s pc_col
execute as @a[distance=..28] if score @s pc_id = #tid pc_sys run scoreboard players set #near_ok pc_sys 1
execute if score #tcol pc_sys matches 1 if entity @e[type=minecraft:marker,tag=pc_heart_c1,distance=..28] run scoreboard players set #near_ok pc_sys 1
execute if score #tcol pc_sys matches 2 if entity @e[type=minecraft:marker,tag=pc_heart_c2,distance=..28] run scoreboard players set #near_ok pc_sys 1
execute if score #tcol pc_sys matches 3 if entity @e[type=minecraft:marker,tag=pc_heart_c3,distance=..28] run scoreboard players set #near_ok pc_sys 1
execute if score #tcol pc_sys matches 4 if entity @e[type=minecraft:marker,tag=pc_heart_c4,distance=..28] run scoreboard players set #near_ok pc_sys 1
