# ============================================================================
# ui/status.mcfunction — Текущая фаза, таймер, цикл и модификатор
# ============================================================================

scoreboard players set @s status 0
scoreboard players operation #min pc_sys = #timer pc_sys
scoreboard players operation #min pc_sys /= #c60 pc_sys
scoreboard players operation #sec pc_sys = #timer pc_sys
scoreboard players operation #sec pc_sys %= #c60 pc_sys

tellraw @s {text:"========== ⏱ СТАТУС СЕЗОНА ==========",color:"gold",bold:true}
execute if score #phase pc_sys matches 0 run tellraw @s ["",{text:"Фаза: ",color:"gray"},{text:"Перемирие (Холодная война)",color:"green",bold:true},{text:" | Цикл #",color:"gray"},{score:{name:"#cycle",objective:"pc_sys"},color:"yellow"}]
execute if score #phase pc_sys matches 1 run tellraw @s ["",{text:"Фаза: ",color:"gray"},{text:"⚔ СУДНАЯ НОЧЬ",color:"red",bold:true},{text:" | Цикл #",color:"gray"},{score:{name:"#cycle",objective:"pc_sys"},color:"yellow"}]
execute if score #sec pc_sys matches ..9 run tellraw @s ["",{text:"Таймер: ",color:"gray"},{score:{name:"#min",objective:"pc_sys"},color:"white",bold:true},{text:":0",color:"white",bold:true},{score:{name:"#sec",objective:"pc_sys"},color:"white",bold:true},{text:"  |  Онлайн для автостарта: ",color:"gray"},{score:{name:"#online",objective:"pc_sys"},color:"aqua"},{text:"/",color:"gray"},{score:{name:"#min_players",objective:"pc_sys"},color:"aqua"}]
execute if score #sec pc_sys matches 10.. run tellraw @s ["",{text:"Таймер: ",color:"gray"},{score:{name:"#min",objective:"pc_sys"},color:"white",bold:true},{text:":",color:"white",bold:true},{score:{name:"#sec",objective:"pc_sys"},color:"white",bold:true},{text:"  |  Онлайн для автостарта: ",color:"gray"},{score:{name:"#online",objective:"pc_sys"},color:"aqua"},{text:"/",color:"gray"},{score:{name:"#min_players",objective:"pc_sys"},color:"aqua"}]
execute if score #paused pc_sys matches 1 run tellraw @s {text:"⏸ Таймер на паузе (решение хоста).",color:"yellow"}
execute if score #phase pc_sys matches 1 if score #modifier pc_sys matches 1 run tellraw @s {text:"Модификатор: 🌕 Классическая Судная ночь",color:"red"}
execute if score #phase pc_sys matches 1 if score #modifier pc_sys matches 2 run tellraw @s {text:"Модификатор: 🎭 Ночь Маскарада (ники и смерти скрыты!)",color:"dark_purple"}
execute if score #phase pc_sys matches 1 if score #modifier pc_sys matches 3 run tellraw @s {text:"Модификатор: 💰 Сезон Охоты (Топ-3 Враги народа, Bounty ×1.5!)",color:"gold"}
execute if score #phase pc_sys matches 1 if score #modifier pc_sys matches 4 run tellraw @s {text:"Модификатор: 📦 Золотая лихорадка (2 Сундука раздора!)",color:"yellow"}
execute if score #phase pc_sys matches 1 if score #modifier pc_sys matches 5 run tellraw @s {text:"Модификатор: ⛈ Грозовой фронт (вечная гроза)",color:"aqua"}
execute if score #phase pc_sys matches 1 if score #modifier pc_sys matches 6 run tellraw @s {text:"Модификатор: 🩸 Кровавый Раж (бафф за килл + PvP ×1.5 ОВ!)",color:"dark_red"}
execute if score #phase pc_sys matches 1 if score #modifier pc_sys matches 7 run tellraw @s {text:"Модификатор: 👁 Ночь Открытых Карт (радар 2 игроков каждые 4 мин)",color:"light_purple"}
execute if score #phase pc_sys matches 1 if score #modifier pc_sys matches 8 run tellraw @s {text:"Модификатор: 🛡 Осадный Рубеж (Сердца ×1.5 ОВ + бафф защиты дома)",color:"blue"}
tellraw @s ["",{text:"[← Назад в меню]",color:"yellow",click_event:{action:"run_command",command:"/trigger menu"}}]
