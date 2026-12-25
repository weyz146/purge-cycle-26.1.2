# Секундный тик Подставного маяка (as/at marker pc_decoy)
scoreboard players remove @s pc_sys 1
particle minecraft:flame ~ ~3 ~ 0.4 5 0.4 0.02 25 force
particle minecraft:end_rod ~ ~5 ~ 0.2 5 0.2 0.01 12 force

scoreboard players operation #dc_mod pc_sys = @s pc_sys
scoreboard players operation #dc_mod pc_sys %= #c3 pc_sys
execute if score #dc_mod pc_sys matches 0 run playsound minecraft:block.bell.use master @a ~ ~ ~ 1.3 0.75

execute if score @s pc_sys matches ..0 run kill @s
