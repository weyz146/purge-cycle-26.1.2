# Периодический слив координат Топ-1 и игроков с Bounty >= 12 алм. (каждые 6 мин)
scoreboard players set #leaked_any pc_sys 0
execute as @a run function purge_cycle:phase/leak_if_wanted
