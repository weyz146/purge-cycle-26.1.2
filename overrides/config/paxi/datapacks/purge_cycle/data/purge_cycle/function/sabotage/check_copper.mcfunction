# Диверсия #1: «Медный будильник (26.1)» — настройка нотного блока на меди в 25 бл. от цели/Сердца
scoreboard players set @s pc_noteblock 0
execute unless score #phase pc_sys matches 0 run return 0
execute unless score @s pc_contract matches 1 run return 0

# Проверяем нотный блок на меди вдоль взгляда игрока (1..5 блоков)
scoreboard players set #copper_ok pc_sys 0
execute anchored eyes positioned ^ ^ ^1 if block ~ ~ ~ minecraft:note_block if block ~ ~-1 ~ #purge_cycle:copper_blocks run scoreboard players set #copper_ok pc_sys 1
execute anchored eyes positioned ^ ^ ^1.8 if block ~ ~ ~ minecraft:note_block if block ~ ~-1 ~ #purge_cycle:copper_blocks run scoreboard players set #copper_ok pc_sys 1
execute anchored eyes positioned ^ ^ ^2.5 if block ~ ~ ~ minecraft:note_block if block ~ ~-1 ~ #purge_cycle:copper_blocks run scoreboard players set #copper_ok pc_sys 1
execute anchored eyes positioned ^ ^ ^3.2 if block ~ ~ ~ minecraft:note_block if block ~ ~-1 ~ #purge_cycle:copper_blocks run scoreboard players set #copper_ok pc_sys 1
execute anchored eyes positioned ^ ^ ^4.0 if block ~ ~ ~ minecraft:note_block if block ~ ~-1 ~ #purge_cycle:copper_blocks run scoreboard players set #copper_ok pc_sys 1
execute anchored eyes positioned ^ ^ ^4.8 if block ~ ~ ~ minecraft:note_block if block ~ ~-1 ~ #purge_cycle:copper_blocks run scoreboard players set #copper_ok pc_sys 1
execute if score #copper_ok pc_sys matches 0 run return 0

function purge_cycle:sabotage/check_near_25
execute if score #near_ok pc_sys matches 1 run function purge_cycle:sabotage/complete
