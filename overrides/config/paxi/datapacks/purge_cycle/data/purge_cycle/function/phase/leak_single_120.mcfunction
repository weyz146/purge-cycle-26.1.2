execute store result score #lx pc_sys run data get entity @s Pos[0] 1
execute store result score #lz pc_sys run data get entity @s Pos[2] 1
execute store result score #rx pc_sys run random value -120..120
execute store result score #rz pc_sys run random value -120..120
scoreboard players operation #lx pc_sys += #rx pc_sys
scoreboard players operation #lz pc_sys += #rz pc_sys
tellraw @a ["",{text:"  • ",color:"light_purple"},{selector:"@s",color:"yellow"},{text:" — квадрат ±120 бл. от [X: ",color:"gray"},{score:{name:"#lx",objective:"pc_sys"},color:"aqua"},{text:", Z: ",color:"gray"},{score:{name:"#lz",objective:"pc_sys"},color:"aqua"},{text:"]",color:"gray"}]
