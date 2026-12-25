# Выбор свежей цели (не союзник и не прошлая цель)
execute if score #picked_id pc_sys matches 1.. run return 0
execute if score #my_col pc_sys matches 1.. if score @s pc_col = #my_col pc_sys run return 0
execute if score @s pc_id = #last_t pc_sys run return 0
scoreboard players operation #picked_id pc_sys = @s pc_id
