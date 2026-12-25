# Обработка разрушения Сердца Коалиции (#hcol = 1..4, #hdef = онлайн-защитники)
# В Перемирие, при оффлайн-защитниках или без врага рядом -> восстанавливаем блок!
scoreboard players set #valid_raid pc_sys 1
execute if score #phase pc_sys matches 0 run scoreboard players set #valid_raid pc_sys 0
execute if score #hdef pc_sys matches ..0 run scoreboard players set #valid_raid pc_sys 0
execute if score #hbrk pc_sys = #cycle pc_sys run scoreboard players set #valid_raid pc_sys 0

# Проверяем наличие хотя бы 1 враждебного рейдера в радиусе 10 блоков
scoreboard players set #has_raider pc_sys 0
execute if score #hcol pc_sys matches 1 if entity @a[distance=..10,scores={pc_col=0}] run scoreboard players set #has_raider pc_sys 1
execute if score #hcol pc_sys matches 1 if entity @a[distance=..10,scores={pc_col=2..4}] run scoreboard players set #has_raider pc_sys 1
execute if score #hcol pc_sys matches 2 if entity @a[distance=..10,scores={pc_col=0..1}] run scoreboard players set #has_raider pc_sys 1
execute if score #hcol pc_sys matches 2 if entity @a[distance=..10,scores={pc_col=3..4}] run scoreboard players set #has_raider pc_sys 1
execute if score #hcol pc_sys matches 3 if entity @a[distance=..10,scores={pc_col=0..2}] run scoreboard players set #has_raider pc_sys 1
execute if score #hcol pc_sys matches 3 if entity @a[distance=..10,scores={pc_col=4}] run scoreboard players set #has_raider pc_sys 1
execute if score #hcol pc_sys matches 4 if entity @a[distance=..10,scores={pc_col=0..3}] run scoreboard players set #has_raider pc_sys 1
execute if score #has_raider pc_sys matches 0 run scoreboard players set #valid_raid pc_sys 0

# Если рейд невалиден -> мгновенно восстанавливаем Сердце и чистим выпавший Магнетит
execute if score #valid_raid pc_sys matches 0 run setblock ~ ~ ~ minecraft:lodestone replace
execute if score #valid_raid pc_sys matches 0 run kill @e[type=minecraft:item,distance=..5,nbt={Item:{id:"minecraft:lodestone"}}]
execute if score #valid_raid pc_sys matches 0 if score #phase pc_sys matches 0 run tellraw @a[distance=..10] {text:"[КОАЛИЦИЯ] В Перемирие Сердце Коалиции неприкосновенно!",color:"red"}
execute if score #valid_raid pc_sys matches 0 if score #phase pc_sys matches 1 if score #hdef pc_sys matches ..0 run tellraw @a[distance=..10] {text:"[АНТИ-ОФФЛАЙН] Защитники коалиции не в сети — их Сердце защищено!",color:"red"}
execute if score #valid_raid pc_sys matches 0 run return 0

# ВАЛИДНЫЙ ЗАХВАТ И РАЗРУШЕНИЕ СЕРДЦА!
kill @e[type=minecraft:item,distance=..5,nbt={Item:{id:"minecraft:lodestone"}}]
scoreboard players add #night_hearts pc_sys 1
execute if score #hcol pc_sys matches 1 run scoreboard players operation #c1_broken pc_sys = #cycle pc_sys
execute if score #hcol pc_sys matches 2 run scoreboard players operation #c2_broken pc_sys = #cycle pc_sys
execute if score #hcol pc_sys matches 3 run scoreboard players operation #c3_broken pc_sys = #cycle pc_sys
execute if score #hcol pc_sys matches 4 run scoreboard players operation #c4_broken pc_sys = #cycle pc_sys

# Размер награды: 150 ОВ (или 225 ОВ в «Осадном Рубеже»!) делится среди рейдеров в 25 бл.
scoreboard players set #hreward pc_sys 150
execute if score #modifier pc_sys matches 8 run scoreboard players set #hreward pc_sys 225

scoreboard players set #raider_cnt pc_sys 0
execute as @a[distance=..25] unless score @s pc_col = #hcol pc_sys run tag @s add pc_heart_raider
execute as @a[tag=pc_heart_raider] run scoreboard players add #raider_cnt pc_sys 1
execute if score #raider_cnt pc_sys matches 1.. run scoreboard players operation #hshare pc_sys = #hreward pc_sys
execute if score #raider_cnt pc_sys matches 1.. run scoreboard players operation #hshare pc_sys /= #raider_cnt pc_sys

execute as @a[tag=pc_heart_raider] run scoreboard players operation @s pc_points += #hshare pc_sys
execute as @a[tag=pc_heart_raider] run scoreboard players add @s pc_tokens 5
execute as @a[tag=pc_heart_raider] run scoreboard players add @s pc_hearts 1
execute as @a[tag=pc_heart_raider] run advancement grant @s only purge_cycle:heart_breaker
execute as @a[tag=pc_heart_raider] run tellraw @s ["",{text:"[РЕЙТИНГ] Разрушение Сердца Коалиции: +",color:"gold",bold:true},{score:{name:"#hshare",objective:"pc_sys"},color:"green",bold:true},{text:" ОВ | +5 ЧР!",color:"light_purple",bold:true}]
execute as @a[tag=pc_heart_raider,limit=1,sort=nearest] run function purge_cycle:items/give_banner_shard
tag @a remove pc_heart_raider

# Штраф защитникам (-10% ОВ + Слабость 5 мин + Подсветка 15 сек)
execute as @a if score @s pc_col = #hcol pc_sys run function purge_cycle:coalition/penalize_defender

summon minecraft:lightning_bolt ~ ~ ~
execute as @a at @s run playsound minecraft:entity.wither.death master @s ~ ~ ~ 0.8 0.9
tellraw @a {text:"================================================",color:"dark_red"}
execute if score #hcol pc_sys matches 1 run tellraw @a {text:"☠ СЕРДЦЕ КОАЛИЦИИ [АЛЫЕ] ПАЛО В СУДНУЮ НОЧЬ!",color:"red",bold:true}
execute if score #hcol pc_sys matches 2 run tellraw @a {text:"☠ СЕРДЦЕ КОАЛИЦИИ [ШТОРМ] ПАЛО В СУДНУЮ НОЧЬ!",color:"aqua",bold:true}
execute if score #hcol pc_sys matches 3 run tellraw @a {text:"☠ СЕРДЦЕ КОАЛИЦИИ [ОРДЕН] ПАЛО В СУДНУЮ НОЧЬ!",color:"gold",bold:true}
execute if score #hcol pc_sys matches 4 run tellraw @a {text:"☠ СЕРДЦЕ КОАЛИЦИИ [ТЕНЬ] ПАЛО В СУДНУЮ НОЧЬ!",color:"dark_purple",bold:true}
tellraw @a ["",{text:"Рейдеры разделили ",color:"gray"},{score:{name:"#hreward",objective:"pc_sys"},color:"green",bold:true},{text:" ОВ и забрали Осколок Знамени!",color:"gray"}]
tellraw @a {text:"================================================",color:"dark_red"}

kill @s
