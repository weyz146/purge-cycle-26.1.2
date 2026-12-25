# ============================================================================
# on_player_death.mcfunction — Защита анти-спавнкилл (15с) + Маскарад
# ============================================================================

scoreboard players set @s pc_deaths 0
scoreboard players set @s pc_respawn_prot 15
effect give @s minecraft:resistance 15 4 true
effect give @s minecraft:fire_resistance 15 0 true

execute if score #phase pc_sys matches 1 if score #modifier pc_sys matches 2 run tellraw @a ["",{text:"☠ ",color:"dark_gray"},{text:"Кто-то пал во тьме Маскарада...",color:"gray",italic:true}]
title @s actionbar {text:"🛡 Анти-спавнкилл: защита на 15 секунд!",color:"green"}
