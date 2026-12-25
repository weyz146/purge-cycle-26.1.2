# Пеленг ближайшего врага (выполняется as/at игрок с активным Компасом Охотника)
scoreboard players operation #u_id pc_sys = @s pc_id
scoreboard players operation #u_col pc_sys = @s pc_col
scoreboard players set #h_found pc_sys 0
execute store result score #px pc_sys run data get entity @s Pos[0] 1
execute store result score #pz pc_sys run data get entity @s Pos[2] 1

execute as @a[distance=0.1..,sort=nearest] run function purge_cycle:gadgets/pick_nearest_enemy

execute if score #h_found pc_sys matches 0 run title @s actionbar {text:"🧭 Компас Охотника: врагов в этом измерении не найдено.",color:"gray"}
execute if score #h_found pc_sys matches 0 run return 0

# Вычисляем направление (dx, dz) и примерную дистанцию (шаг 25 бл.)
scoreboard players operation #dx pc_sys = #tx pc_sys
scoreboard players operation #dx pc_sys -= #px pc_sys
scoreboard players operation #dz pc_sys = #tz pc_sys
scoreboard players operation #dz pc_sys -= #pz pc_sys

scoreboard players operation #adx pc_sys = #dx pc_sys
execute if score #adx pc_sys matches ..-1 run scoreboard players set #m1 pc_sys -1
execute if score #adx pc_sys matches ..-1 run scoreboard players operation #adx pc_sys *= #m1 pc_sys
scoreboard players operation #adz pc_sys = #dz pc_sys
execute if score #adz pc_sys matches ..-1 run scoreboard players set #m1 pc_sys -1
execute if score #adz pc_sys matches ..-1 run scoreboard players operation #adz pc_sys *= #m1 pc_sys

scoreboard players operation #dist pc_sys = #adx pc_sys
scoreboard players operation #dist pc_sys += #adz pc_sys
scoreboard players operation #dist pc_sys /= #c25 pc_sys
scoreboard players operation #dist pc_sys *= #c25 pc_sys
execute if score #dist pc_sys matches ..24 run scoreboard players set #dist pc_sys 25

# Выводим направление (Север = -Z, Юг = +Z, Восток = +X, Запад = -X)
execute if score #adx pc_sys >= #adz pc_sys if score #dx pc_sys matches 0.. run title @s actionbar ["",{text:"🧭 Враг на ВОСТОКЕ (~",color:"aqua",bold:true},{score:{name:"#dist",objective:"pc_sys"},color:"white",bold:true},{text:" бл.) [",color:"aqua"},{score:{name:"@s",objective:"pc_hunter_sec"},color:"gray"},{text:"с]",color:"gray"}]
execute if score #adx pc_sys >= #adz pc_sys if score #dx pc_sys matches ..-1 run title @s actionbar ["",{text:"🧭 Враг на ЗАПАДЕ (~",color:"aqua",bold:true},{score:{name:"#dist",objective:"pc_sys"},color:"white",bold:true},{text:" бл.) [",color:"aqua"},{score:{name:"@s",objective:"pc_hunter_sec"},color:"gray"},{text:"с]",color:"gray"}]
execute if score #adz pc_sys > #adx pc_sys if score #dz pc_sys matches 0.. run title @s actionbar ["",{text:"🧭 Враг на ЮГЕ (~",color:"aqua",bold:true},{score:{name:"#dist",objective:"pc_sys"},color:"white",bold:true},{text:" бл.) [",color:"aqua"},{score:{name:"@s",objective:"pc_hunter_sec"},color:"gray"},{text:"с]",color:"gray"}]
execute if score #adz pc_sys > #adx pc_sys if score #dz pc_sys matches ..-1 run title @s actionbar ["",{text:"🧭 Враг на СЕВЕРЕ (~",color:"aqua",bold:true},{score:{name:"#dist",objective:"pc_sys"},color:"white",bold:true},{text:" бл.) [",color:"aqua"},{score:{name:"@s",objective:"pc_hunter_sec"},color:"gray"},{text:"с]",color:"gray"}]
