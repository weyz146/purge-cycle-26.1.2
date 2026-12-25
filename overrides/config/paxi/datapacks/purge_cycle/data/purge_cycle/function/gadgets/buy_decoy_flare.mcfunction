execute if score @s pc_tokens matches ..2 run tellraw @s {text:"Недостаточно Жетонов ЧР (нужно 3 ЧР)!",color:"red"}
execute if score @s pc_tokens matches ..2 run return 0
scoreboard players remove @s pc_tokens 3
function purge_cycle:items/give_decoy_flare
execute at @s run playsound minecraft:entity.villager.yes master @s ~ ~ ~ 0.8 1.1
tellraw @s {text:"[ЧЁРНЫЙ РЫНОК] Куплен Подставной маяк (×1)!",color:"green"}
