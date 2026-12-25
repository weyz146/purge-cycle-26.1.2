# Выполняется as цель (сравнивает не сам/не союзник), списывает алмазы у pc_orderer
execute if score @s pc_id = #oid pc_sys run return 0
execute if score #ocol pc_sys matches 1.. if score @s pc_col = #ocol pc_sys run return 0

scoreboard players set #found_t pc_sys 1
execute store result storage purge_cycle:tmp cost int 1 run scoreboard players get #bcost pc_sys
execute as @a[tag=pc_orderer,limit=1] run function purge_cycle:bounty/take_diamonds_macro with storage purge_cycle:tmp

scoreboard players operation @s pc_bounty += #bamt pc_sys
scoreboard players operation #tb pc_sys = @s pc_bounty
scoreboard players operation #tb pc_sys += @s pc_pub_bounty

execute as @a at @s run playsound minecraft:block.bell.use master @s ~ ~ ~ 0.9 0.85
execute if score #banon pc_sys matches 0 run tellraw @a ["",{text:"💀 [BOUNTY] ",color:"gold",bold:true},{selector:"@a[tag=pc_orderer,limit=1]",color:"yellow"},{text:" добавил ",color:"white"},{score:{name:"#bamt",objective:"pc_sys"},color:"aqua",bold:true},{text:" алм. за голову ",color:"white"},{selector:"@s",color:"red",bold:true},{text:"! (Итого: ",color:"gray"},{score:{name:"#tb",objective:"pc_sys"},color:"aqua"},{text:" алм.)",color:"gray"}]
execute if score #banon pc_sys matches 1 run tellraw @a ["",{text:"💀 [BOUNTY] ",color:"gold",bold:true},{text:"Кто-то анонимно",color:"dark_gray",italic:true},{text:" добавил ",color:"white"},{score:{name:"#bamt",objective:"pc_sys"},color:"aqua",bold:true},{text:" алм. за голову ",color:"white"},{selector:"@s",color:"red",bold:true},{text:"! (Итого: ",color:"gray"},{score:{name:"#tb",objective:"pc_sys"},color:"aqua"},{text:" алм.)",color:"gray"}]
