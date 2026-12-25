execute if score #i_found pc_sys matches 1 run return 0
execute if score @s pc_id = #u_id pc_sys run return 0
execute if score #u_col pc_sys matches 1.. if score @s pc_col = #u_col pc_sys run return 0

scoreboard players set #i_found pc_sys 1
execute store result score #ix pc_sys run data get entity @s Pos[0] 1
execute store result score #iz pc_sys run data get entity @s Pos[2] 1
execute store result score #rx pc_sys run random value -80..80
execute store result score #rz pc_sys run random value -80..80
scoreboard players operation #ix pc_sys += #rx pc_sys
scoreboard players operation #iz pc_sys += #rz pc_sys

tellraw @a[tag=pc_intel_user] ["",{text:"📡 [ДОСЬЕ РАЗВЕДКИ] ",color:"light_purple",bold:true},{text:"Цель ",color:"white"},{selector:"@s",color:"red",bold:true},{text:" — квадрат ±80 бл. от [X: ",color:"white"},{score:{name:"#ix",objective:"pc_sys"},color:"aqua",bold:true},{text:", Z: ",color:"white"},{score:{name:"#iz",objective:"pc_sys"},color:"aqua",bold:true},{text:"]",color:"white"}]
tellraw @s {text:"Вам показалось, что за вами кто-то следит...",color:"dark_gray",italic:true}
