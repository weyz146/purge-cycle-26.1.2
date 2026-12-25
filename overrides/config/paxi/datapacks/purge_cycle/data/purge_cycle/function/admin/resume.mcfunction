scoreboard players set #paused pc_sys 0
scoreboard players set #waiting pc_sys 0
tellraw @a {text:"▶ Таймер Судного Цикла возобновлён!",color:"green"}
function purge_cycle:ui/update_bossbar
