# Секундный отсчёт Фейк-динамита (as/at marker pc_fake_tnt)
scoreboard players remove @s pc_sys 1
execute if score @s pc_sys matches 1.. run particle minecraft:smoke ~ ~0.6 ~ 0.3 0.4 0.3 0.02 15 force
execute if score @s pc_sys matches 1.. run return 0

# Взрыв: частицы + звук + безопасный Wind Charge для отбрасывания БЕЗ урона блокам!
particle minecraft:explosion_emitter ~ ~0.5 ~ 0.5 0.5 0.5 0.1 2 force
particle minecraft:campfire_cosy_smoke ~ ~0.5 ~ 1.6 1.0 1.6 0.04 50 force
playsound minecraft:entity.generic.explode master @a ~ ~ ~ 1.4 0.95
summon minecraft:wind_charge ~ ~0.4 ~ {Motion:[0.0,-1.0,0.0]}
title @a[distance=..8] actionbar {text:"💥 БУМ! (Фейк-динамит — блоки целы!)",color:"red"}

# Проверка диверсии #2 «Подрыв нервов» у владельца (в радиусе 14 бл. от цели!)
scoreboard players operation #ft_owner pc_sys = @s pc_id
execute if score #phase pc_sys matches 0 as @a if score @s pc_id = #ft_owner pc_sys if score @s pc_contract matches 2 run function purge_cycle:gadgets/check_nerve_sabotage

kill @s
