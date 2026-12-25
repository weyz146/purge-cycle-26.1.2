scoreboard players set #paused pc_sys 1
tellraw @a {text:"⏸ Таймер Судного Цикла поставлен на паузу хостом.",color:"yellow"}
function purge_cycle:ui/update_bossbar
