scoreboard players remove #timer pc_sys 1800
execute if score #timer pc_sys matches ..5 run scoreboard players set #timer pc_sys 15
tellraw @a {text:"⏱ Хост сократил таймер текущей фазы на 30 минут.",color:"aqua"}
function purge_cycle:ui/update_bossbar
