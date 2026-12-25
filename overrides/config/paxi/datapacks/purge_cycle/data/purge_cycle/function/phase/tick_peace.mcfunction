# ============================================================================
# phase/tick_peace.mcfunction — Секундный тик Перемирия
# ============================================================================

execute if score #timer pc_sys matches 1.. run scoreboard players remove #timer pc_sys 1

# Сирена за 10 минут до Судной ночи
execute if score #warned pc_sys matches 0 if score #timer pc_sys <= #warn_sec pc_sys if score #timer pc_sys matches 1.. run function purge_cycle:phase/warn_pre_purge

# Когда таймер дошёл до 0: проверяем минимальный онлайн (5 из 8)
execute if score #timer pc_sys matches ..0 if score #online pc_sys >= #min_players pc_sys run function purge_cycle:phase/start_purge
execute if score #timer pc_sys matches ..0 if score #online pc_sys < #min_players pc_sys run scoreboard players set #waiting pc_sys 1
