# ============================================================================
# coalition/place_heart.mcfunction — Установка Сердца Коалиции (ПКМ по heart_placer)
# ============================================================================

advancement revoke @s only purge_cycle:internal/use_heart_placer

execute unless score #phase pc_sys matches 0 run tellraw @s {text:"[КОАЛИЦИЯ] Устанавливать Сердце можно только в Перемирие!",color:"red"}
execute unless score #phase pc_sys matches 0 run function purge_cycle:items/give_heart_placer
execute unless score #phase pc_sys matches 0 run return 0

execute if score @s pc_col matches 0 run tellraw @s {text:"[КОАЛИЦИЯ] Вы должны состоять в коалиции!",color:"red"}
execute if score @s pc_col matches 0 run return 0

execute unless dimension minecraft:overworld run tellraw @s {text:"[КОАЛИЦИЯ] Сердце Коалиции должно стоять в Верхнем мире (Overworld)!",color:"red"}
execute unless dimension minecraft:overworld run function purge_cycle:items/give_heart_placer
execute unless dimension minecraft:overworld run return 0

execute store result score #hx pc_sys run data get entity @s Pos[0] 1
execute store result score #hy pc_sys run data get entity @s Pos[1] 1
execute store result score #hz pc_sys run data get entity @s Pos[2] 1

execute if score #hy pc_sys matches ..39 run tellraw @s {text:"[КОАЛИЦИЯ] Слишком глубоко! Высота Y должна быть не ниже 40.",color:"red"}
execute if score #hy pc_sys matches ..39 run function purge_cycle:items/give_heart_placer
execute if score #hy pc_sys matches ..39 run return 0

scoreboard players set #far pc_sys 0
execute if score #hx pc_sys matches 1501.. run scoreboard players set #far pc_sys 1
execute if score #hx pc_sys matches ..-1501 run scoreboard players set #far pc_sys 1
execute if score #hz pc_sys matches 1501.. run scoreboard players set #far pc_sys 1
execute if score #hz pc_sys matches ..-1501 run scoreboard players set #far pc_sys 1
execute if score #far pc_sys matches 1 run tellraw @s {text:"[КОАЛИЦИЯ] Слишком далеко! Сердце должно быть в радиусе 1500 блоков от [0, 0].",color:"red"}
execute if score #far pc_sys matches 1 run function purge_cycle:items/give_heart_placer
execute if score #far pc_sys matches 1 run return 0

# Удаляем старое Сердце этой коалиции, если было
execute if score @s pc_col matches 1 at @e[type=minecraft:marker,tag=pc_heart_c1] run setblock ~ ~ ~ minecraft:air
execute if score @s pc_col matches 1 run kill @e[type=minecraft:marker,tag=pc_heart_c1]
execute if score @s pc_col matches 2 at @e[type=minecraft:marker,tag=pc_heart_c2] run setblock ~ ~ ~ minecraft:air
execute if score @s pc_col matches 2 run kill @e[type=minecraft:marker,tag=pc_heart_c2]
execute if score @s pc_col matches 3 at @e[type=minecraft:marker,tag=pc_heart_c3] run setblock ~ ~ ~ minecraft:air
execute if score @s pc_col matches 3 run kill @e[type=minecraft:marker,tag=pc_heart_c3]
execute if score @s pc_col matches 4 at @e[type=minecraft:marker,tag=pc_heart_c4] run setblock ~ ~ ~ minecraft:air
execute if score @s pc_col matches 4 run kill @e[type=minecraft:marker,tag=pc_heart_c4]

# Ставим новый Магнетит и невидимый маркер прямо на позиции игрока (и поднимаем игрока на 1 блок)
setblock ~ ~ ~ minecraft:lodestone replace
tp @s ~ ~1.1 ~
execute if score @s pc_col matches 1 run summon minecraft:marker ~ ~ ~ {Tags:["pc_heart","pc_heart_c1"]}
execute if score @s pc_col matches 2 run summon minecraft:marker ~ ~ ~ {Tags:["pc_heart","pc_heart_c2"]}
execute if score @s pc_col matches 3 run summon minecraft:marker ~ ~ ~ {Tags:["pc_heart","pc_heart_c3"]}
execute if score @s pc_col matches 4 run summon minecraft:marker ~ ~ ~ {Tags:["pc_heart","pc_heart_c4"]}

playsound minecraft:block.beacon.activate master @a ~ ~ ~ 1.2 1.0
particle minecraft:enchant ~ ~1 ~ 0.6 0.6 0.6 0.1 40 force
tellraw @s ["",{text:"[КОАЛИЦИЯ] ♥ Сердце установлено на [",color:"gold",bold:true},{score:{name:"#hx",objective:"pc_sys"},color:"aqua"},{text:", ",color:"gray"},{score:{name:"#hy",objective:"pc_sys"},color:"aqua"},{text:", ",color:"gray"},{score:{name:"#hz",objective:"pc_sys"},color:"aqua"},{text:"]! Защищайте его в Судную ночь!",color:"gold"}]
