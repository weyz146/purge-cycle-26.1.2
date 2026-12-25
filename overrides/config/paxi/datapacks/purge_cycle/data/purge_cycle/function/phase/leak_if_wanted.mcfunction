scoreboard players operation #tb pc_sys = @s pc_bounty
scoreboard players operation #tb pc_sys += @s pc_pub_bounty
scoreboard players set #should_leak pc_sys 0
execute if score @s pc_id = #boss_id pc_sys if score #boss_pts pc_sys matches 1.. run scoreboard players set #should_leak pc_sys 1
execute if score #tb pc_sys matches 12.. run scoreboard players set #should_leak pc_sys 1
execute if score #should_leak pc_sys matches 0 run return 0

execute if score #leaked_any pc_sys matches 0 run tellraw @a {text:"📡 [СЛИВ РАЗВЕДКИ] Примерные квадраты самых разыскиваемых целей:",color:"gold",bold:true}
scoreboard players set #leaked_any pc_sys 1

execute store result score #lx pc_sys run data get entity @s Pos[0] 1
execute store result score #lz pc_sys run data get entity @s Pos[2] 1

# Одиночки-Наёмники: погрешность ±150, участники коалиций: ±100
execute if score @s pc_col matches 0 store result score #rx pc_sys run random value -150..150
execute if score @s pc_col matches 0 store result score #rz pc_sys run random value -150..150
execute if score @s pc_col matches 1.. store result score #rx pc_sys run random value -100..100
execute if score @s pc_col matches 1.. store result score #rz pc_sys run random value -100..100
scoreboard players operation #lx pc_sys += #rx pc_sys
scoreboard players operation #lz pc_sys += #rz pc_sys

execute if score @s pc_col matches 0 run tellraw @a ["",{text:"  [РАЗЫСКИВАЕТСЯ] ",color:"red",bold:true},{selector:"@s",color:"white"},{text:" (награда ",color:"gray"},{score:{name:"#tb",objective:"pc_sys"},color:"aqua"},{text:" алм.) — ±150 бл. от [X: ",color:"gray"},{score:{name:"#lx",objective:"pc_sys"},color:"aqua"},{text:", Z: ",color:"gray"},{score:{name:"#lz",objective:"pc_sys"},color:"aqua"},{text:"]",color:"gray"}]
execute if score @s pc_col matches 1.. run tellraw @a ["",{text:"  [РАЗЫСКИВАЕТСЯ] ",color:"red",bold:true},{selector:"@s",color:"white"},{text:" (награда ",color:"gray"},{score:{name:"#tb",objective:"pc_sys"},color:"aqua"},{text:" алм.) — ±100 бл. от [X: ",color:"gray"},{score:{name:"#lx",objective:"pc_sys"},color:"aqua"},{text:", Z: ",color:"gray"},{score:{name:"#lz",objective:"pc_sys"},color:"aqua"},{text:"]",color:"gray"}]
