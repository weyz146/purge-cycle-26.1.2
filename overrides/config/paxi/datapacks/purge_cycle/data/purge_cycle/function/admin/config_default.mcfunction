# Стандартный сезонный режим (Перемирие 120 мин, Судная ночь 35 мин, мин. онлайн 5 из 8)
scoreboard players set #peace_sec pc_sys 7200
scoreboard players set #purge_sec pc_sys 2100
scoreboard players set #warn_sec pc_sys 600
scoreboard players set #min_players pc_sys 5
scoreboard players set #timer pc_sys 7200
tellraw @a {text:"⚙ [СЕЗОННЫЙ РЕЖИМ] Перемирие: 120 мин | Судная ночь: 35 мин | Мин. онлайн: 5/8.",color:"green"}
function purge_cycle:ui/update_bossbar
