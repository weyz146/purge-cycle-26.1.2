execute if score @s pc_id = #u_id pc_sys run return 0
execute if score #u_col pc_sys matches 1.. if score @s pc_col = #u_col pc_sys run return 0
effect give @s minecraft:blindness 4 0 false
