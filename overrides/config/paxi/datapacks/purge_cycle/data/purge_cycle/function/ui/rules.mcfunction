# ============================================================================
# ui/rules.mcfunction — Шпаргалка по правилам сезона (/trigger rules)
# ============================================================================

scoreboard players set @s rules 0

tellraw @s {text:"========== 📜 ПРАВИЛА «СУДНОГО ЦИКЛА» ==========",color:"gold",bold:true}
tellraw @s ["",{text:"1. Перемирие (~2 ч): ",color:"green",bold:true},{text:"PvP и TNT выключены. Строй базу, вступай в коалицию, выполняй тайные диверсии и вешай Bounty.",color:"gray"}]
tellraw @s ["",{text:"2. Судная ночь (35 мин): ",color:"red",bold:true},{text:"PvP, охота, аирдроп «Сундук раздора», рейды Сердец. Цикл 1: без TNT | Цикл 2: +TNT | Цикл 3+: всё!",color:"gray"}]
tellraw @s ["",{text:"3. Коалиции (до 3 чел.): ",color:"aqua",bold:true},{text:"нет огня по своим, чат /tm, Сердце на базе. Выход в Судную ночь = Предательство (-50 ОВ)!",color:"gray"}]
tellraw @s ["",{text:"4. Наёмники (одиночки): ",color:"light_purple",bold:true},{text:"+25% к очкам/жетонам за диверсии и Bounty, слабее слив координат (±150 бл.).",color:"gray"}]
tellraw @s ["",{text:"5. Корона Топ-1 [БОСС]: ",color:"gold",bold:true},{text:"выбирает модификатор ночи, но получает авто-Bounty, слив квадрата ±100 бл. и отдаёт 15% ОВ убийце!",color:"gray"}]
tellraw @s ["",{text:"6. Вендетта: ",color:"dark_red",bold:true},{text:"если тебя убили в Судную ночь — в следующую ночь получишь ×2 ОВ за месть обидчику!",color:"gray"}]
tellraw @s ["",{text:"[← Назад в меню]",color:"yellow",click_event:{action:"run_command",command:"/trigger menu"}}]
