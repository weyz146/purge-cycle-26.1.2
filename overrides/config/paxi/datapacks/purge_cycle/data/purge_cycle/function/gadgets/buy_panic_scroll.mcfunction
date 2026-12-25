execute if score @s pc_tokens matches ..1 run tellraw @s {text:"Недостаточно Жетонов ЧР (нужно 2 ЧР)!",color:"red"}
execute if score @s pc_tokens matches ..1 run return 0
scoreboard players remove @s pc_tokens 2
function purge_cycle:items/give_panic_scroll
execute at @s run playsound minecraft:entity.villager.yes master @s ~ ~ ~ 0.8 1.1
tellraw @s {text:"[ЧЁРНЫЙ РЫНОК] Куплен Свиток паники (×2)!",color:"green"}
