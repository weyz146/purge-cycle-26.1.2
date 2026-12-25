# Проверка доли времени на поверхности >= 70% (surf*100 / total >= 70)
scoreboard players operation #temp pc_sys = @s pc_surf_sec
scoreboard players operation #temp pc_sys *= #c100 pc_sys
scoreboard players operation #temp pc_sys /= @s pc_night_sec
execute if score #temp pc_sys matches 70.. run scoreboard players add @s pc_points 35
execute if score #temp pc_sys matches 70.. run scoreboard players add @s pc_tokens 2
execute if score #temp pc_sys matches 70.. run advancement grant @s only purge_cycle:survive_purge
execute if score #temp pc_sys matches 70.. run tellraw @s {text:"[РЕЙТИНГ] Выживание на поверхности: +35 ОВ | +2 ЧР!",color:"green"}
