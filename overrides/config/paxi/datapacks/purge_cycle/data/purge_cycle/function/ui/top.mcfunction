# ============================================================================
# ui/top.mcfunction — Живой рейтинг игроков и коалиций (/trigger top)
# ============================================================================

scoreboard players set @s top 0

# Подсчёт очков коалиций
scoreboard players set #c1_pts pc_sys 0
scoreboard players set #c2_pts pc_sys 0
scoreboard players set #c3_pts pc_sys 0
scoreboard players set #c4_pts pc_sys 0
execute as @a[scores={pc_col=1}] run scoreboard players operation #c1_pts pc_sys += @s pc_points
execute as @a[scores={pc_col=2}] run scoreboard players operation #c2_pts pc_sys += @s pc_points
execute as @a[scores={pc_col=3}] run scoreboard players operation #c3_pts pc_sys += @s pc_points
execute as @a[scores={pc_col=4}] run scoreboard players operation #c4_pts pc_sys += @s pc_points

tag @s add pc_viewer
tellraw @s {text:"========== 👑 РЕЙТИНГ ИГРОКОВ (ОВ) ==========",color:"gold",bold:true}
execute as @a run function purge_cycle:ui/top_row
tellraw @s {text:"---------- 🛡 РЕЙТИНГ КОАЛИЦИЙ ----------",color:"gold"}
execute if score #c1_cnt pc_sys matches 1.. run tellraw @s ["",{text:"• [АЛЫЕ] ",color:"red",bold:true},{score:{name:"#c1_pts",objective:"pc_sys"},color:"green",bold:true},{text:" ОВ (",color:"gray"},{score:{name:"#c1_cnt",objective:"pc_sys"},color:"white"},{text:"/3 чел.)",color:"gray"}]
execute if score #c2_cnt pc_sys matches 1.. run tellraw @s ["",{text:"• [ШТОРМ] ",color:"aqua",bold:true},{score:{name:"#c2_pts",objective:"pc_sys"},color:"green",bold:true},{text:" ОВ (",color:"gray"},{score:{name:"#c2_cnt",objective:"pc_sys"},color:"white"},{text:"/3 чел.)",color:"gray"}]
execute if score #c3_cnt pc_sys matches 1.. run tellraw @s ["",{text:"• [ОРДЕН] ",color:"gold",bold:true},{score:{name:"#c3_pts",objective:"pc_sys"},color:"green",bold:true},{text:" ОВ (",color:"gray"},{score:{name:"#c3_cnt",objective:"pc_sys"},color:"white"},{text:"/3 чел.)",color:"gray"}]
execute if score #c4_cnt pc_sys matches 1.. run tellraw @s ["",{text:"• [ТЕНЬ] ",color:"dark_purple",bold:true},{score:{name:"#c4_pts",objective:"pc_sys"},color:"green",bold:true},{text:" ОВ (",color:"gray"},{score:{name:"#c4_cnt",objective:"pc_sys"},color:"white"},{text:"/3 чел.)",color:"gray"}]
tellraw @s ["",{text:"(Рейтинг также виден в Табе)  ",color:"dark_gray"},{text:"[← Назад в меню]",color:"yellow",click_event:{action:"run_command",command:"/trigger menu"}}]
tag @s remove pc_viewer
