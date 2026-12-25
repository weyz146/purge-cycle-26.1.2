# ============================================================================
# gadgets/use_smoke_grenade.mcfunction — Дымовая шашка (дым + слепота + рывок)
# ============================================================================

advancement revoke @s only purge_cycle:internal/use_smoke_grenade

scoreboard players operation #u_id pc_sys = @s pc_id
scoreboard players operation #u_col pc_sys = @s pc_col

execute at @s run particle minecraft:campfire_cosy_smoke ~ ~1 ~ 2.2 1.2 2.2 0.03 95 force
execute at @s run playsound minecraft:entity.generic.extinguish_fire master @a ~ ~ ~ 1.2 0.8
effect give @s minecraft:speed 4 1 false

execute at @s as @a[distance=0.1..6.5] run function purge_cycle:gadgets/blind_enemy
title @s actionbar {text:"💨 Дымовая шашка активирована!",color:"gray"}
