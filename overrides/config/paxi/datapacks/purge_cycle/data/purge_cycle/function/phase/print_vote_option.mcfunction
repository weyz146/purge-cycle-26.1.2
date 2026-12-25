# Печать одной кликабельной строки модификатора (использует #show_idx 1..3 и #show_mod 1..8)
execute if score #show_idx pc_sys matches 1 run tellraw @s ["",{text:"  [Выбрать #1] ",color:"yellow",bold:true,click_event:{action:"run_command",command:"/trigger vote set 1"}},{text:"→ ",color:"gray"}]
execute if score #show_idx pc_sys matches 2 run tellraw @s ["",{text:"  [Выбрать #2] ",color:"yellow",bold:true,click_event:{action:"run_command",command:"/trigger vote set 2"}},{text:"→ ",color:"gray"}]
execute if score #show_idx pc_sys matches 3 run tellraw @s ["",{text:"  [Выбрать #3] ",color:"yellow",bold:true,click_event:{action:"run_command",command:"/trigger vote set 3"}},{text:"→ ",color:"gray"}]

execute if score #show_mod pc_sys matches 1 run tellraw @s {text:"    🌕 Классическая Судная ночь (стандарт + 1 аирдроп)",color:"white"}
execute if score #show_mod pc_sys matches 2 run tellraw @s {text:"    🎭 Ночь Маскарада (скрытые ники и анонимные смерти)",color:"light_purple"}
execute if score #show_mod pc_sys matches 3 run tellraw @s {text:"    💰 Сезон Охоты (Топ-3 Враги народа + Bounty ×1.5 ОВ)",color:"gold"}
execute if score #show_mod pc_sys matches 4 run tellraw @s {text:"    📦 Золотая лихорадка (2 Сундука раздора за ночь)",color:"yellow"}
execute if score #show_mod pc_sys matches 5 run tellraw @s {text:"    ⛈ Грозовой фронт (вечная гроза всю ночь)",color:"aqua"}
execute if score #show_mod pc_sys matches 6 run tellraw @s {text:"    🩸 Кровавый Раж (боевой кураж за килл + PvP ×1.5 ОВ)",color:"red"}
execute if score #show_mod pc_sys matches 7 run tellraw @s {text:"    👁 Ночь Открытых Карт (радар 2 игроков каждые 4 мин)",color:"light_purple"}
execute if score #show_mod pc_sys matches 8 run tellraw @s {text:"    🛡 Осадный Рубеж (Сердца ×1.5 ОВ + Сопротивление дома)",color:"blue"}
