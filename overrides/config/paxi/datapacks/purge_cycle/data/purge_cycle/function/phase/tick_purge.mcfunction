# ============================================================================
# phase/tick_purge.mcfunction — Секундный тик Судной ночи
# ============================================================================

scoreboard players remove #timer pc_sys 1
scoreboard players add #elapsed pc_sys 1

# 1. Трекинг активности на поверхности (Y >= 45 в Overworld)
execute as @a run scoreboard players add @s pc_night_sec 1
execute as @a at @s in minecraft:overworld if entity @s[y=45,dy=300] run scoreboard players add @s pc_surf_sec 1

# 2. Расписание Сундуков раздора
# Золотая лихорадка (#modifier=4): 2 аирдропа (10 мин и 24 мин)
execute if score #modifier pc_sys matches 4 if score #drops_spawned pc_sys matches 0 if score #elapsed pc_sys matches 600.. run function purge_cycle:phase/spawn_airdrop
execute if score #modifier pc_sys matches 4 if score #drops_spawned pc_sys matches 1 if score #elapsed pc_sys matches 1440.. run function purge_cycle:phase/spawn_airdrop
# Остальные модификаторы: 1 аирдроп в середине ночи (~15 мин)
execute unless score #modifier pc_sys matches 4 if score #drops_spawned pc_sys matches 0 if score #elapsed pc_sys matches 900.. run function purge_cycle:phase/spawn_airdrop

# 3. Модификатор #8 «Осадный Рубеж»: Сопротивление I защитникам в радиусе 30 бл. от их Сердца
execute if score #modifier pc_sys matches 8 at @e[type=minecraft:marker,tag=pc_heart_c1] run effect give @a[scores={pc_col=1},distance=..30] minecraft:resistance 3 0 true
execute if score #modifier pc_sys matches 8 at @e[type=minecraft:marker,tag=pc_heart_c2] run effect give @a[scores={pc_col=2},distance=..30] minecraft:resistance 3 0 true
execute if score #modifier pc_sys matches 8 at @e[type=minecraft:marker,tag=pc_heart_c3] run effect give @a[scores={pc_col=3},distance=..30] minecraft:resistance 3 0 true
execute if score #modifier pc_sys matches 8 at @e[type=minecraft:marker,tag=pc_heart_c4] run effect give @a[scores={pc_col=4},distance=..30] minecraft:resistance 3 0 true

# 4. Модификатор #7 «Ночь Открытых Карт»: каждые 4 мин (240с) слив 2 случайных игроков
scoreboard players operation #temp pc_sys = #elapsed pc_sys
scoreboard players set #c240 pc_sys 240
scoreboard players operation #temp pc_sys %= #c240 pc_sys
execute if score #modifier pc_sys matches 7 if score #elapsed pc_sys matches 60.. if score #temp pc_sys matches 0 run function purge_cycle:phase/radar_pulse

# 5. Периодический слив координат Топ-1 и крупных Bounty каждые 6 мин (360с)
scoreboard players operation #temp2 pc_sys = #elapsed pc_sys
scoreboard players set #c360 pc_sys 360
scoreboard players operation #temp2 pc_sys %= #c360 pc_sys
execute if score #elapsed pc_sys matches 60.. if score #temp2 pc_sys matches 0 run function purge_cycle:phase/leak_wanted

# 6. Завершение Судной ночи
execute if score #timer pc_sys matches ..0 run function purge_cycle:phase/end_purge
