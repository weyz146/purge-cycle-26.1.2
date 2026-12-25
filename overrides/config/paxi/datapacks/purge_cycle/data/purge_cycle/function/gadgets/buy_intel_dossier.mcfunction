execute if score @s pc_tokens matches ..4 run tellraw @s {text:"Недостаточно Жетонов ЧР (нужно 5 ЧР)!",color:"red"}
execute if score @s pc_tokens matches ..4 run return 0
scoreboard players remove @s pc_tokens 5
function purge_cycle:items/give_intel_dossier
execute at @s run playsound minecraft:entity.villager.yes master @s ~ ~ ~ 0.8 1.1
tellraw @s {text:"[ЧЁРНЫЙ РЫНОК] Куплено Досье Разведки (×1)!",color:"green"}
