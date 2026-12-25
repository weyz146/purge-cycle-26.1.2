# Кликабельное меню коалиций (до 3 игроков в каждой!)
function purge_cycle:coalition/refresh_teams

tellraw @s {text:"========== 🛡 КОАЛИЦИИ (МАКС. 3 ЧЕЛ.) ==========",color:"aqua",bold:true}
execute if score @s pc_col matches 0 run tellraw @s {text:"Ваш статус: Вольный [Наёмник] (+25% к наградам за диверсии и Bounty)",color:"gray"}
execute if score @s pc_col matches 1 run tellraw @s {text:"Ваша коалиция: [АЛЫЕ] | Чат команды: /tm <текст>",color:"red",bold:true}
execute if score @s pc_col matches 2 run tellraw @s {text:"Ваша коалиция: [ШТОРМ] | Чат команды: /tm <текст>",color:"aqua",bold:true}
execute if score @s pc_col matches 3 run tellraw @s {text:"Ваша коалиция: [ОРДЕН] | Чат команды: /tm <текст>",color:"gold",bold:true}
execute if score @s pc_col matches 4 run tellraw @s {text:"Ваша коалиция: [ТЕНЬ] | Чат команды: /tm <текст>",color:"dark_purple",bold:true}

tellraw @s ["",{text:"  [Вступить: АЛЫЕ] ",color:"red",bold:true,click_event:{action:"run_command",command:"/trigger col set 11"}},{text:"(",color:"gray"},{score:{name:"#c1_cnt",objective:"pc_sys"},color:"white"},{text:"/3)   ",color:"gray"},{text:"[Вступить: ШТОРМ] ",color:"aqua",bold:true,click_event:{action:"run_command",command:"/trigger col set 12"}},{text:"(",color:"gray"},{score:{name:"#c2_cnt",objective:"pc_sys"},color:"white"},{text:"/3)",color:"gray"}]
tellraw @s ["",{text:"  [Вступить: ОРДЕН] ",color:"gold",bold:true,click_event:{action:"run_command",command:"/trigger col set 13"}},{text:"(",color:"gray"},{score:{name:"#c3_cnt",objective:"pc_sys"},color:"white"},{text:"/3)  ",color:"gray"},{text:"[Вступить: ТЕНЬ] ",color:"dark_purple",bold:true,click_event:{action:"run_command",command:"/trigger col set 14"}},{text:"(",color:"gray"},{score:{name:"#c4_cnt",objective:"pc_sys"},color:"white"},{text:"/3)",color:"gray"}]
tellraw @s ["",{text:"[♥ Взять Сердце Коалиции]",color:"gold",bold:true,click_event:{action:"run_command",command:"/trigger col set 30"},hover_event:{action:"show_text",value:{text:"Поставь на базе (Overworld, Y>=40, до 1500 бл. от центра)",color:"gold"}}},{text:"   "},{text:"[🚪 Выйти из коалиции]",color:"dark_red",click_event:{action:"run_command",command:"/trigger col set 20"},hover_event:{action:"show_text",value:{text:"В Судную ночь выход = ПРЕДАТЕЛЬСТВО (-50 ОВ)!",color:"red"}}}]
tellraw @s ["",{text:"[← Назад в меню]",color:"yellow",click_event:{action:"run_command",command:"/trigger menu"}}]
