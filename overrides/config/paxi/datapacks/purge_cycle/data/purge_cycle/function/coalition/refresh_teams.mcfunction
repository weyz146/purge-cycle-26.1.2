# ============================================================================
# coalition/refresh_teams.mcfunction — Синхронизация команд, Топ-1 и Маскарада
# ============================================================================

# 1. Подсчёт числа участников в каждой из 4 коалиций
scoreboard players set #c1_cnt pc_sys 0
scoreboard players set #c2_cnt pc_sys 0
scoreboard players set #c3_cnt pc_sys 0
scoreboard players set #c4_cnt pc_sys 0
execute as @a[scores={pc_col=1}] run scoreboard players add #c1_cnt pc_sys 1
execute as @a[scores={pc_col=2}] run scoreboard players add #c2_cnt pc_sys 1
execute as @a[scores={pc_col=3}] run scoreboard players add #c3_cnt pc_sys 1
execute as @a[scores={pc_col=4}] run scoreboard players add #c4_cnt pc_sys 1

# 2. Поиск лидера рейтинга Топ-1 (#boss_id, #boss_pts)
scoreboard players set #boss_pts pc_sys 0
scoreboard players set #boss_id pc_sys 0
execute as @a if score @s pc_points > #boss_pts pc_sys run function purge_cycle:coalition/set_boss_candidate

# 3. Назначение команд каждому игроку
execute as @a[scores={pc_col=1}] run team join pc_c1 @s
execute as @a[scores={pc_col=2}] run team join pc_c2 @s
execute as @a[scores={pc_col=3}] run team join pc_c3 @s
execute as @a[scores={pc_col=4}] run team join pc_c4 @s
execute as @a[scores={pc_col=0}] run function purge_cycle:coalition/assign_solo_team

# 4. Видимость ников: в Маскараде (#phase=1, #modifier=2) ники скрыты!
execute if score #phase pc_sys matches 1 if score #modifier pc_sys matches 2 run function purge_cycle:coalition/hide_nametags
execute unless score #phase pc_sys matches 1 run function purge_cycle:coalition/show_nametags
execute if score #phase pc_sys matches 1 unless score #modifier pc_sys matches 2 run function purge_cycle:coalition/show_nametags
