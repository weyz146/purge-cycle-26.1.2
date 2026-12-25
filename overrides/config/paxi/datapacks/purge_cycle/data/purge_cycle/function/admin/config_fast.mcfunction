# Быстрый тестовый режим (Перемирие 15 мин, Судная ночь 10 мин, мин. онлайн 1)
scoreboard players set #peace_sec pc_sys 900
scoreboard players set #purge_sec pc_sys 600
scoreboard players set #warn_sec pc_sys 120
scoreboard players set #min_players pc_sys 1
scoreboard players set #timer pc_sys 900
tellraw @a {text:"⚙ [ТЕСТ-РЕЖИМ] Перемирие: 15 мин | Судная ночь: 10 мин | Мин. онлайн: 1.",color:"yellow"}
function purge_cycle:ui/update_bossbar
