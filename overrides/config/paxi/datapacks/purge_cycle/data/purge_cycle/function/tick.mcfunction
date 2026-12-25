# ============================================================================
# tick.mcfunction — Лёгкий 20-tps диспетчер
# ============================================================================

# 1. Инициализация новых игроков
execute as @a unless score @s pc_id matches 1.. run function purge_cycle:player_init

# 2. Обработка /trigger меню и действий от всех игроков (без прав OP!)
execute as @a[scores={menu=1..}] run function purge_cycle:ui/menu
execute as @a[scores={rules=1..}] run function purge_cycle:ui/rules
execute as @a[scores={status=1..}] run function purge_cycle:ui/status
execute as @a[scores={top=1..}] run function purge_cycle:ui/top
execute as @a[scores={stats=1..}] run function purge_cycle:ui/stats
execute as @a[scores={col=1..}] run function purge_cycle:coalition/handle_trigger
execute as @a[scores={bounty=1..}] run function purge_cycle:bounty/handle_trigger
execute as @a[scores={contract=1..}] run function purge_cycle:sabotage/handle_trigger
execute as @a[scores={market=1..}] run function purge_cycle:gadgets/market_buy
execute as @a[scores={vote=1..}] run function purge_cycle:phase/vote_handler

# 3. Анти-спавнкилл (сразу после смерти игрока даём 15 сек защиты)
execute as @a[scores={pc_deaths=1..}] run function purge_cycle:on_player_death

# 4. Захват Сундука раздора при открытии сундука рядом с незахваченным аирдропом
execute as @a[scores={pc_open_chest=1..}] at @s run function purge_cycle:phase/check_claim_airdrop

# 5. Диверсия #1: «Медный будильник (26.1)» при настройке нотного блока
execute as @a[scores={pc_noteblock=1..}] at @s run function purge_cycle:sabotage/check_copper

# 6. Диверсия #5: «Гнилой сюрприз» — проверка выброшенной Улики саботажа
execute if score #phase pc_sys matches 0 run function purge_cycle:sabotage/check_evidence

# 7. Эскалация разрушений: запрет Кристаллов Энда / Визера до Цикла 3 и TNT-вагонеток до Цикла 2
execute if score #phase pc_sys matches 0 run function purge_cycle:phase/block_peace_explosives
execute if score #phase pc_sys matches 1 if score #cycle pc_sys matches ..1 run function purge_cycle:phase/block_peace_explosives
execute if score #phase pc_sys matches 1 if score #cycle pc_sys matches 2 run function purge_cycle:phase/block_tier2_explosives

# 8. Контроль целостности Сердец Коалиций
function purge_cycle:coalition/check_hearts

# 9. Главный секундный тик (раз в 20 тиков = 0 нагрузки на TPS)
scoreboard players add #tick_div pc_sys 1
execute if score #tick_div pc_sys matches 20.. run function purge_cycle:second_tick
