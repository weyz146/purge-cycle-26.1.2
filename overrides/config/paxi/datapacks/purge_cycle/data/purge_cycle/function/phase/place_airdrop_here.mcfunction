# Выполняется as/at pc_drop_finder на безопасной поверхности Overworld
setblock ~ ~-1 ~ minecraft:gilded_blackstone replace
setblock ~ ~ ~ minecraft:chest replace

# Выбираем уровень лута по циклу (в Золотой лихорадке +1 уровень!)
scoreboard players set #dtier pc_sys 1
execute if score #cycle pc_sys matches 2 run scoreboard players set #dtier pc_sys 2
execute if score #cycle pc_sys matches 3.. run scoreboard players set #dtier pc_sys 3
execute if score #modifier pc_sys matches 4 if score #dtier pc_sys matches ..2 run scoreboard players add #dtier pc_sys 1

execute if score #dtier pc_sys matches 1 run loot insert ~ ~ ~ loot purge_cycle:chests/supply_drop_t1
execute if score #dtier pc_sys matches 2 run loot insert ~ ~ ~ loot purge_cycle:chests/supply_drop_t2
execute if score #dtier pc_sys matches 3.. run loot insert ~ ~ ~ loot purge_cycle:chests/supply_drop_t3

summon minecraft:lightning_bolt ~ ~ ~

execute store result score #dx pc_sys run data get entity @s Pos[0] 1
execute store result score #dy pc_sys run data get entity @s Pos[1] 1
execute store result score #dz pc_sys run data get entity @s Pos[2] 1

tag @s remove pc_drop_finder
tag @s add pc_airdrop_unclaimed

execute as @a at @s run playsound minecraft:entity.ender_dragon.growl master @s ~ ~ ~ 0.6 1.3
tellraw @a {text:"================================================",color:"dark_gray"}
tellraw @a ["",{text:"📦 СУНДУК РАЗДОРА (Уровень ",color:"gold",bold:true},{score:{name:"#dtier",objective:"pc_sys"},color:"yellow",bold:true},{text:") СБРОШЕН С НЕБА!",color:"gold",bold:true}]
tellraw @a ["",{text:"Координаты: [",color:"gray"},{score:{name:"#dx",objective:"pc_sys"},color:"aqua",bold:true},{text:", ",color:"gray"},{score:{name:"#dy",objective:"pc_sys"},color:"aqua",bold:true},{text:", ",color:"gray"},{score:{name:"#dz",objective:"pc_sys"},color:"aqua",bold:true},{text:"] (Overworld)",color:"gray"}]
tellraw @a {text:"Первый открывший сундук получит +60 ОВ и +4 ЧР!",color:"green"}
tellraw @a {text:"================================================",color:"dark_gray"}
