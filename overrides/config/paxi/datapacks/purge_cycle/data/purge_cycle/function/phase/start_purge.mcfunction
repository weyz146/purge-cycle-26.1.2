# ============================================================================
# phase/start_purge.mcfunction — Запуск Судной ночи
# ============================================================================

scoreboard players set #phase pc_sys 1
scoreboard players add #cycle pc_sys 1
scoreboard players operation #timer pc_sys = #purge_sec pc_sys
scoreboard players set #elapsed pc_sys 0
scoreboard players set #paused pc_sys 0
scoreboard players set #waiting pc_sys 0
scoreboard players set #warned pc_sys 0
scoreboard players set #drops_spawned pc_sys 0
scoreboard players set #night_kills pc_sys 0
scoreboard players set #night_bounties pc_sys 0
scoreboard players set #night_drops pc_sys 0
scoreboard players set #night_hearts pc_sys 0

# Очищаем старые маркеры аирдропов
kill @e[type=minecraft:marker,tag=pc_airdrop_unclaimed]

# Выбор модификатора (если не задан вручную и не выбран Боссом — случайный 1..8)
execute if score #forced_mod pc_sys matches 1..8 run scoreboard players operation #modifier pc_sys = #forced_mod pc_sys
execute unless score #forced_mod pc_sys matches 1..8 if score #voted_mod pc_sys matches 1..8 run scoreboard players operation #modifier pc_sys = #voted_mod pc_sys
execute unless score #forced_mod pc_sys matches 1..8 unless score #voted_mod pc_sys matches 1..8 store result score #modifier pc_sys run random value 1..8
scoreboard players set #forced_mod pc_sys 0
scoreboard players set #voted_mod pc_sys 0

# Сброс ночных счётчиков игроков
scoreboard players set @a pc_last_victim 0
scoreboard players set @a pc_surf_sec 0
scoreboard players set @a pc_night_sec 0

# Игровые правила 26.1 (snake_case)
gamerule pvp true
gamerule advance_time false
gamerule players_sleeping_percentage 101
time set midnight

# Эскалация 3 уровней: Цикл 1 (без TNT), Цикл 2 (+TNT), Цикл 3+ (всё!)
execute if score #cycle pc_sys matches ..1 run gamerule tnt_explodes false
execute if score #cycle pc_sys matches 2.. run gamerule tnt_explodes true

# Модификатор #2 Маскарад / #5 Грозовой фронт
execute if score #modifier pc_sys matches 2 run gamerule show_death_messages false
execute unless score #modifier pc_sys matches 2 run gamerule show_death_messages true
execute if score #modifier pc_sys matches 5 run gamerule advance_weather false
execute if score #modifier pc_sys matches 5 run weather thunder 9999

# Обновляем команды (применяет nametagVisibility=never при Маскараде) и раздаём «Враг народа»
function purge_cycle:coalition/refresh_teams
function purge_cycle:bounty/assign_public_enemy

# Оповещение и звук
execute as @a at @s run playsound minecraft:entity.wither.spawn master @s ~ ~ ~ 0.85 0.75
title @a times 10 80 20
title @a title ["",{text:"⚔ СУДНАЯ НОЧЬ #",color:"red",bold:true},{score:{name:"#cycle",objective:"pc_sys"},color:"gold",bold:true}]
title @a subtitle {text:"PvP открыт! Спать нельзя — охота началась!",color:"gray"}

tellraw @a {text:"================================================",color:"dark_red"}
tellraw @a ["",{text:"⚔ НАЧАЛАСЬ СУДНАЯ НОЧЬ #",color:"dark_red",bold:true},{score:{name:"#cycle",objective:"pc_sys"},color:"gold",bold:true},{text:"!",color:"dark_red",bold:true}]
execute if score #modifier pc_sys matches 1 run tellraw @a {text:"Модификатор: 🌕 Классическая Судная ночь — стандартные правила, 1 Сундук раздора.",color:"gold"}
execute if score #modifier pc_sys matches 2 run tellraw @a {text:"Модификатор: 🎭 Ночь Маскарада — ники над головами скрыты, смерти анонимны!",color:"light_purple"}
execute if score #modifier pc_sys matches 3 run tellraw @a {text:"Модификатор: 💰 Сезон Охоты — Топ-3 стали Врагами народа, очки за Bounty ×1.5!",color:"gold"}
execute if score #modifier pc_sys matches 4 run tellraw @a {text:"Модификатор: 📦 Золотая лихорадка — за ночь упадут сразу 2 Сундука раздора!",color:"yellow"}
execute if score #modifier pc_sys matches 5 run tellraw @a {text:"Модификатор: ⛈ Грозовой фронт — вечная гроза всю ночь!",color:"aqua"}
execute if score #modifier pc_sys matches 6 run tellraw @a {text:"Модификатор: 🩸 Кровавый Раж — бафф боевого куража за убийство и ×1.5 ОВ в PvP!",color:"red"}
execute if score #modifier pc_sys matches 7 run tellraw @a {text:"Модификатор: 👁 Ночь Открытых Карт — радар каждые 4 мин палит 2 случайных игроков!",color:"light_purple"}
execute if score #modifier pc_sys matches 8 run tellraw @a {text:"Модификатор: 🛡 Осадный Рубеж — разрушение Сердец ×1.5 ОВ (+225), защитникам Сопротивление I дома!",color:"blue"}

execute if score #cycle pc_sys matches 1 run tellraw @a {text:"Эскалация Ур.1 («Ночь ножей»): PvP, ловушки и грабёж открыты; TNT и кристаллы ещё заблокированы.",color:"yellow"}
execute if score #cycle pc_sys matches 2 run tellraw @a {text:"Эскалация Ур.2 («Осада»): PvP и TNT открыты; кристаллы Энда и Визеры ещё заблокированы.",color:"gold"}
execute if score #cycle pc_sys matches 3.. run tellraw @a {text:"Эскалация Ур.3 («Тотальная война»): РАЗБЛОКИРОВАНО ВСЁ (TNT, кристаллы Энда, Визеры)!",color:"dark_red",bold:true}
tellraw @a {text:"================================================",color:"dark_red"}

function purge_cycle:ui/update_bossbar
