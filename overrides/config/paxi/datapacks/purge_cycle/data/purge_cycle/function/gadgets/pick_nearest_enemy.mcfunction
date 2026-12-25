execute if score #h_found pc_sys matches 1 run return 0
execute if score @s pc_id = #u_id pc_sys run return 0
execute if score #u_col pc_sys matches 1.. if score @s pc_col = #u_col pc_sys run return 0
scoreboard players set #h_found pc_sys 1
execute store result score #tx pc_sys run data get entity @s Pos[0] 1
execute store result score #tz pc_sys run data get entity @s Pos[2] 1
