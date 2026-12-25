# Печать текущего задания диверсии и имени цели
scoreboard players operation #tid pc_sys = @s pc_ctarget
tag @s add pc_sviewer
execute as @a if score @s pc_id = #tid pc_sys run tellraw @a[tag=pc_sviewer] ["",{text:"Цель: ",color:"gray"},{selector:"@s",color:"red",bold:true}]
tag @s remove pc_sviewer

execute if score @s pc_contract matches 1 run tellraw @s {text:"Задание: 🎺 Медный будильник (26.1) — Поставь нотный блок НА медный блок в радиусе 25 бл. от цели или её Сердца и кликни ПКМ!",color:"white"}
execute if score @s pc_contract matches 2 run tellraw @s {text:"Задание: 💣 Подрыв нервов — Взорви Фейк-динамит (/trigger market) в радиусе 14 бл. от цели!",color:"white"}
execute if score @s pc_contract matches 3 run tellraw @s ["",{text:"Задание: 👁 Тень на хвосте — Незаметно проведи 25 сек в радиусе 18 бл. от цели! (Прогресс: ",color:"white"},{score:{name:"@s",objective:"pc_cprog"},color:"yellow",bold:true},{text:"/25с)",color:"white"}]
execute if score @s pc_contract matches 4 run tellraw @s {text:"Задание: 🐣 Крошечное нашествие (26.1) — Используй Бирку или Золотой одуванчик на детёныше моба в 28 бл. от цели или её Сердца!",color:"white"}
execute if score @s pc_contract matches 5 run tellraw @s {text:"Задание: ✉ Гнилой сюрприз — Выброси «Улику саботажа» (Q) в радиусе 22 бл. от цели или её Сердца!",color:"white"}
