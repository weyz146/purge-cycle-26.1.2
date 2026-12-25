# ============================================================================
# sabotage/handle_trigger.mcfunction — Тайные диверсии (/trigger contract)
# 1 = статус/меню | 2 = взять новую диверсию | 3 = отменить (кулдаун 10 мин)
# ============================================================================

scoreboard players operation #sv pc_sys = @s contract
scoreboard players set @s contract 0

execute if score #sv pc_sys matches 1 run function purge_cycle:sabotage/menu
execute if score #sv pc_sys matches 2 run function purge_cycle:sabotage/assign
execute if score #sv pc_sys matches 3 run function purge_cycle:sabotage/skip
