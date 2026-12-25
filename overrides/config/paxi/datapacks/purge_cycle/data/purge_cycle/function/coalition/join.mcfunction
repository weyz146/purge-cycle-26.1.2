# Вступление в коалицию (#cv = 11..14 -> target = 1..4), только в Перемирие, макс. 3 игрока!
execute unless score #phase pc_sys matches 0 run tellraw @s {text:"[КОАЛИЦИЯ] Вступать в коалицию можно только во время Перемирия!",color:"red"}
execute unless score #phase pc_sys matches 0 run return 0

execute if score @s pc_col matches 1.. run tellraw @s {text:"[КОАЛИЦИЯ] Вы уже в коалиции! Сначала выйдите из текущей.",color:"red"}
execute if score @s pc_col matches 1.. run return 0

scoreboard players operation #ctarget pc_sys = #cv pc_sys
scoreboard players remove #ctarget pc_sys 10

execute if score #ctarget pc_sys matches 1 if score #c1_cnt pc_sys matches 3.. run tellraw @s {text:"[КОАЛИЦИЯ] В коалиции [АЛЫЕ] уже максимум участников (3/3)!",color:"red"}
execute if score #ctarget pc_sys matches 1 if score #c1_cnt pc_sys matches 3.. run return 0
execute if score #ctarget pc_sys matches 2 if score #c2_cnt pc_sys matches 3.. run tellraw @s {text:"[КОАЛИЦИЯ] В коалиции [ШТОРМ] уже максимум участников (3/3)!",color:"red"}
execute if score #ctarget pc_sys matches 2 if score #c2_cnt pc_sys matches 3.. run return 0
execute if score #ctarget pc_sys matches 3 if score #c3_cnt pc_sys matches 3.. run tellraw @s {text:"[КОАЛИЦИЯ] В коалиции [ОРДЕН] уже максимум участников (3/3)!",color:"red"}
execute if score #ctarget pc_sys matches 3 if score #c3_cnt pc_sys matches 3.. run return 0
execute if score #ctarget pc_sys matches 4 if score #c4_cnt pc_sys matches 3.. run tellraw @s {text:"[КОАЛИЦИЯ] В коалиции [ТЕНЬ] уже максимум участников (3/3)!",color:"red"}
execute if score #ctarget pc_sys matches 4 if score #c4_cnt pc_sys matches 3.. run return 0

scoreboard players operation @s pc_col = #ctarget pc_sys
advancement grant @s only purge_cycle:first_coalition
function purge_cycle:coalition/refresh_teams

execute if score #ctarget pc_sys matches 1 run tellraw @a ["",{text:"[КОАЛИЦИЯ] ",color:"gold"},{selector:"@s",color:"yellow"},{text:" вступил в коалицию ",color:"white"},{text:"[АЛЫЕ]",color:"red",bold:true},{text:"!",color:"white"}]
execute if score #ctarget pc_sys matches 2 run tellraw @a ["",{text:"[КОАЛИЦИЯ] ",color:"gold"},{selector:"@s",color:"yellow"},{text:" вступил в коалицию ",color:"white"},{text:"[ШТОРМ]",color:"aqua",bold:true},{text:"!",color:"white"}]
execute if score #ctarget pc_sys matches 3 run tellraw @a ["",{text:"[КОАЛИЦИЯ] ",color:"gold"},{selector:"@s",color:"yellow"},{text:" вступил в коалицию ",color:"white"},{text:"[ОРДЕН]",color:"gold",bold:true},{text:"!",color:"white"}]
execute if score #ctarget pc_sys matches 4 run tellraw @a ["",{text:"[КОАЛИЦИЯ] ",color:"gold"},{selector:"@s",color:"yellow"},{text:" вступил в коалицию ",color:"white"},{text:"[ТЕНЬ]",color:"dark_purple",bold:true},{text:"!",color:"white"}]
tellraw @s {text:"Совет: приватный чат команды — /tm <текст>. Поставьте Сердце Коалиции на базе через /trigger col!",color:"gray"}
