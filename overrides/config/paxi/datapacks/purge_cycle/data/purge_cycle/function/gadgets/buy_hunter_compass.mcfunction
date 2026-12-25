execute if score @s pc_tokens matches ..3 run tellraw @s {text:"Недостаточно Жетонов ЧР (нужно 4 ЧР)!",color:"red"}
execute if score @s pc_tokens matches ..3 run return 0
scoreboard players remove @s pc_tokens 4
function purge_cycle:items/give_hunter_compass
execute at @s run playsound minecraft:entity.villager.yes master @s ~ ~ ~ 0.8 1.1
tellraw @s {text:"[ЧЁРНЫЙ РЫНОК] Куплен Компас Охотника (×1)!",color:"green"}
