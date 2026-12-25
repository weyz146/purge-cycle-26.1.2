# ============================================================================
# ui/menu.mcfunction — Главное кликабельное меню (/trigger menu)
# ============================================================================

scoreboard players set @s menu 0

tellraw @s {text:"================ ⚔ СУДНЫЙ ЦИКЛ ================",color:"gold",bold:true}
tellraw @s ["",{text:"Ваш рейтинг: ",color:"gray"},{score:{name:"@s",objective:"pc_points"},color:"green",bold:true},{text:" ОВ",color:"green"},{text:"  |  Чёрный рынок: ",color:"gray"},{score:{name:"@s",objective:"pc_tokens"},color:"light_purple",bold:true},{text:" ЧР",color:"light_purple"}]
tellraw @s ["",{text:"[🛡 Коалиции]",color:"aqua",bold:true,click_event:{action:"run_command",command:"/trigger col"},hover_event:{action:"show_text",value:{text:"Вступить, выйти, взять Сердце Коалиции",color:"aqua"}}},{text:"  "},{text:"[💀 Bounty]",color:"red",bold:true,click_event:{action:"run_command",command:"/trigger bounty"},hover_event:{action:"show_text",value:{text:"Доска заказов и назначить награду в алмазах",color:"red"}}},{text:"  "},{text:"[🕵 Диверсии]",color:"yellow",bold:true,click_event:{action:"run_command",command:"/trigger contract"},hover_event:{action:"show_text",value:{text:"Тайные задания Перемирия",color:"yellow"}}}]
tellraw @s ["",{text:"[🕶 Чёрный рынок]",color:"light_purple",bold:true,click_event:{action:"run_command",command:"/trigger market"},hover_event:{action:"show_text",value:{text:"Купить гаджеты за Жетоны ЧР",color:"light_purple"}}},{text:"  "},{text:"[👑 Топ]",color:"gold",bold:true,click_event:{action:"run_command",command:"/trigger top"},hover_event:{action:"show_text",value:{text:"Рейтинг игроков и коалиций",color:"gold"}}},{text:"  "},{text:"[📊 Статистика]",color:"green",bold:true,click_event:{action:"run_command",command:"/trigger stats"},hover_event:{action:"show_text",value:{text:"Твоя статистика и активные Вендетты",color:"green"}}}]
tellraw @s ["",{text:"[⏱ Статус фазы]",color:"white",click_event:{action:"run_command",command:"/trigger status"}},{text:"  "},{text:"[📜 Правила сезона]",color:"gray",click_event:{action:"run_command",command:"/trigger rules"}}]
tellraw @s {text:"Приватный чат коалиции: /tm <сообщение>",color:"dark_gray"}
tellraw @s {text:"================================================",color:"gold"}
