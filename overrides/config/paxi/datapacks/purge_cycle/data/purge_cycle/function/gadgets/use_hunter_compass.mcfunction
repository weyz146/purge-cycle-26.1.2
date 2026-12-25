# ============================================================================
# gadgets/use_hunter_compass.mcfunction — Компас Охотника (30с в Судную ночь)
# ============================================================================

advancement revoke @s only purge_cycle:internal/use_hunter_compass

execute unless score #phase pc_sys matches 1 run tellraw @s {text:"Компас Охотника работает только во время Судной ночи! (предмет возвращён)",color:"red"}
execute unless score #phase pc_sys matches 1 run function purge_cycle:items/give_hunter_compass
execute unless score #phase pc_sys matches 1 run return 0

scoreboard players set @s pc_hunter_sec 30
execute at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 1.0 1.2
tellraw @s {text:"🧭 Компас Охотника активирован на 30 сек! Следите за строкой над хотбаром.",color:"aqua"}
execute at @s run function purge_cycle:gadgets/tick_hunter_compass
