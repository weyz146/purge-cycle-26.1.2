# Запрос предмета-установщика Сердца Коалиции (только в Перемирие)
execute unless score #phase pc_sys matches 0 run tellraw @s {text:"[КОАЛИЦИЯ] Брать и ставить Сердце Коалиции можно только в Перемирие!",color:"red"}
execute unless score #phase pc_sys matches 0 run return 0
execute if score @s pc_col matches 0 run tellraw @s {text:"[КОАЛИЦИЯ] Сердце доступно только участникам коалиции!",color:"red"}
execute if score @s pc_col matches 0 run return 0

function purge_cycle:items/give_heart_placer
tellraw @s {text:"[КОАЛИЦИЯ] Выдан Установщик Сердца! Встаньте на месте базы (Overworld, Y >= 40, до 1500 бл. от [0,0]) и нажмите ПКМ!",color:"gold"}
