# Отправка Топ-1 кликабельного выбора из 3 модификаторов
tellraw @s {text:"👑 [УКАЗ БОССА] Как Топ-1, выберите модификатор грядущей Судной ночи:",color:"gold",bold:true}
scoreboard players operation #show_mod pc_sys = #vote_opt1 pc_sys
scoreboard players set #show_idx pc_sys 1
function purge_cycle:phase/print_vote_option
scoreboard players operation #show_mod pc_sys = #vote_opt2 pc_sys
scoreboard players set #show_idx pc_sys 2
function purge_cycle:phase/print_vote_option
scoreboard players operation #show_mod pc_sys = #vote_opt3 pc_sys
scoreboard players set #show_idx pc_sys 3
function purge_cycle:phase/print_vote_option
