scoreboard players operation #tid pc_sys = @s pc_ctarget
scoreboard players set #sh_ok pc_sys 0
execute as @a[distance=..18] if score @s pc_id = #tid pc_sys run scoreboard players set #sh_ok pc_sys 1
execute if score #sh_ok pc_sys matches 0 run return 0

scoreboard players add @s pc_cprog 1
title @s actionbar ["",{text:"🕵 Разведка за целью: ",color:"light_purple"},{score:{name:"@s",objective:"pc_cprog"},color:"yellow",bold:true},{text:"/25 сек",color:"gray"}]
execute if score @s pc_cprog matches 25.. run function purge_cycle:sabotage/complete
