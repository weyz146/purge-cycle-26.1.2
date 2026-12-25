# Финальный ивент АРМАГЕДДОН: сужение барьера мира 2000 -> 150 за 25 мин + Тотальная война!
scoreboard players set #armageddon pc_sys 1
execute if score #cycle pc_sys matches ..2 run scoreboard players set #cycle pc_sys 2
scoreboard players set #forced_mod pc_sys 6
worldborder center 0 0
worldborder set 2000
worldborder set 150 1500
function purge_cycle:phase/start_purge
tellraw @a {text:"☠ [АРМАГЕДДОН] Барьер мира сжимается с 2000 до 150 бл. за 25 минут к [0, 0]!",color:"dark_purple",bold:true}
