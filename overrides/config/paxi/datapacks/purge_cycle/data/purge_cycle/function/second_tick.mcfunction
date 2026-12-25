# ============================================================================
# second_tick.mcfunction — Главный 1-секундный цикл игры
# ============================================================================

scoreboard players set #tick_div pc_sys 0

# Разрешаем /trigger команды всем игрокам
scoreboard players enable @a menu
scoreboard players enable @a col
scoreboard players enable @a bounty
scoreboard players enable @a contract
scoreboard players enable @a market
scoreboard players enable @a top
scoreboard players enable @a stats
scoreboard players enable @a vote
scoreboard players enable @a rules
scoreboard players enable @a status

# Считаем количество онлайн-игроков
scoreboard players set #online pc_sys 0
execute as @a run scoreboard players add #online pc_sys 1

# Обновляем команды/префиксы раз в 5 секунд
scoreboard players add #team_div pc_sys 1
execute if score #team_div pc_sys matches 5.. run function purge_cycle:coalition/refresh_teams
execute if score #team_div pc_sys matches 5.. run scoreboard players set #team_div pc_sys 0

# Таймер фаз (тикает только если есть хотя бы 1 игрок и нет паузы)
execute if score #online pc_sys matches 1.. if score #paused pc_sys matches 0 if score #phase pc_sys matches 0 run function purge_cycle:phase/tick_peace
execute if score #online pc_sys matches 1.. if score #paused pc_sys matches 0 if score #phase pc_sys matches 1 run function purge_cycle:phase/tick_purge

# Секундные таймеры игроков (анти-спавнкилл, диверсии, Компас Охотника)
execute as @a[scores={pc_respawn_prot=1..}] run scoreboard players remove @s pc_respawn_prot 1
execute as @a[scores={pc_cskip_cd=1..}] run scoreboard players remove @s pc_cskip_cd 1
execute as @a run function purge_cycle:sabotage/tick_player_timers

# Отсчёт Фейк-динамитов и Подставных маяков
execute as @e[type=minecraft:marker,tag=pc_fake_tnt] at @s run function purge_cycle:gadgets/tick_fake_tnt
execute as @e[type=minecraft:marker,tag=pc_decoy] at @s run function purge_cycle:gadgets/tick_decoy

# Визуальный луч частиц над незахваченными Сундуками раздора
execute as @e[type=minecraft:marker,tag=pc_airdrop_unclaimed] at @s run particle minecraft:end_rod ~ ~4 ~ 0.3 6 0.3 0.01 18 force

# Компас Охотника (раз в 3 секунды в Судную ночь)
scoreboard players add #hunt_div pc_sys 1
execute if score #hunt_div pc_sys matches 3.. if score #phase pc_sys matches 1 as @a[scores={pc_hunter_sec=1..}] at @s run function purge_cycle:gadgets/tick_hunter_compass
execute as @a[scores={pc_hunter_sec=1..}] run scoreboard players remove @s pc_hunter_sec 1
execute if score #hunt_div pc_sys matches 3.. run scoreboard players set #hunt_div pc_sys 0

# Обновляем боссбар
function purge_cycle:ui/update_bossbar
