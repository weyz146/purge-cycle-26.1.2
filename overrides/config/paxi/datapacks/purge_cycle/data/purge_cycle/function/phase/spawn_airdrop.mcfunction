# ============================================================================
# phase/spawn_airdrop.mcfunction — Сброс «Сундука раздора» через spreadplayers
# ============================================================================

scoreboard players add #drops_spawned pc_sys 1
execute in minecraft:overworld run summon minecraft:marker 0 100 0 {Tags:["pc_drop_finder"]}
execute in minecraft:overworld run spreadplayers 0 0 180 650 false @e[type=minecraft:marker,tag=pc_drop_finder,limit=1]
execute as @e[type=minecraft:marker,tag=pc_drop_finder,limit=1] at @s run function purge_cycle:phase/place_airdrop_here
