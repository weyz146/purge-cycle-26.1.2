# Выход из коалиции (в Судную ночь = ПРЕДАТЕЛЬСТВО -50 ОВ + [Предатель]!)
execute if score @s pc_col matches 0 run tellraw @s {text:"Вы не состоите в коалиции (вы — Наёмник).",color:"gray"}
execute if score @s pc_col matches 0 run return 0

scoreboard players set @s pc_col 0

execute if score #phase pc_sys matches 0 run tellraw @a ["",{text:"[КОАЛИЦИЯ] ",color:"gold"},{selector:"@s",color:"yellow"},{text:" покинул коалицию и стал вольным Наёмником.",color:"gray"}]

execute if score #phase pc_sys matches 1 run scoreboard players remove @s pc_points 50
execute if score #phase pc_sys matches 1 if score @s pc_points matches ..-1 run scoreboard players set @s pc_points 0
execute if score #phase pc_sys matches 1 run scoreboard players operation @s pc_traitor = #cycle pc_sys
execute if score #phase pc_sys matches 1 as @a at @s run playsound minecraft:entity.wither.spawn master @s ~ ~ ~ 0.7 1.2
execute if score #phase pc_sys matches 1 run tellraw @a {text:"================================================",color:"dark_red"}
execute if score #phase pc_sys matches 1 run tellraw @a ["",{text:"☠ ПРЕДАТЕЛЬСТВО! ",color:"dark_red",bold:true},{selector:"@s",color:"yellow"},{text:" бросил свою коалицию прямо во время Судной ночи! (-50 ОВ, метка [Предатель])",color:"red"}]
execute if score #phase pc_sys matches 1 run tellraw @a {text:"================================================",color:"dark_red"}

function purge_cycle:coalition/refresh_teams
