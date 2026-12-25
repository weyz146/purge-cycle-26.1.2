# ============================================================================
# gadgets/use_intel_dossier.mcfunction — Досье Разведки (±80 бл. в Судную ночь)
# ============================================================================

advancement revoke @s only purge_cycle:internal/use_intel_dossier

execute unless score #phase pc_sys matches 1 run tellraw @s {text:"Досье Разведки работает только во время Судной ночи! (предмет возвращён)",color:"red"}
execute unless score #phase pc_sys matches 1 run function purge_cycle:items/give_intel_dossier
execute unless score #phase pc_sys matches 1 run return 0

scoreboard players operation #u_id pc_sys = @s pc_id
scoreboard players operation #u_col pc_sys = @s pc_col
scoreboard players set #i_found pc_sys 0
tag @s add pc_intel_user

execute as @a[sort=random] run function purge_cycle:gadgets/try_intel_target
tag @s remove pc_intel_user

execute if score #i_found pc_sys matches 0 run tellraw @s {text:"Нет онлайн-врагов для слежки (предмет возвращён).",color:"gray"}
execute if score #i_found pc_sys matches 0 run function purge_cycle:items/give_intel_dossier
