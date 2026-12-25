# Проверка попадания цели диверсии #2 в радиус 14 бл. от взрыва Фейк-динамита (at marker)
scoreboard players operation #tid pc_sys = @s pc_ctarget
scoreboard players set #nw_ok pc_sys 0
execute as @a[distance=..14] if score @s pc_id = #tid pc_sys run scoreboard players set #nw_ok pc_sys 1
execute if score #nw_ok pc_sys matches 1 run function purge_cycle:sabotage/complete
