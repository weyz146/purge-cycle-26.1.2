# Модификатор #7 «Ночь Открытых Карт»: радар сливает 2 случайных игроков (±120 бл.)
tellraw @a {text:"📡 [РАДАР ОТКРЫТЫХ КАРТ] Импульс засёк случайные цели:",color:"light_purple",bold:true}
execute as @r run function purge_cycle:phase/leak_single_120
execute if score #online pc_sys matches 2.. as @r run function purge_cycle:phase/leak_single_120
