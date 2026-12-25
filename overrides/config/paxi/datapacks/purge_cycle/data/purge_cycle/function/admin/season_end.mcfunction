# Финал сезона: расчёт и объявление всех 5 номинаций Зала Славы!
scoreboard players set #aw_auth pc_sys -1
scoreboard players set #aw_merc pc_sys -1
scoreboard players set #aw_shad pc_sys -1
scoreboard players set #aw_chaos pc_sys -1

execute as @a run function purge_cycle:admin/calc_player_awards

scoreboard players set #c1_pts pc_sys 0
scoreboard players set #c2_pts pc_sys 0
scoreboard players set #c3_pts pc_sys 0
scoreboard players set #c4_pts pc_sys 0
execute as @a[scores={pc_col=1}] run scoreboard players operation #c1_pts pc_sys += @s pc_points
execute as @a[scores={pc_col=2}] run scoreboard players operation #c2_pts pc_sys += @s pc_points
execute as @a[scores={pc_col=3}] run scoreboard players operation #c3_pts pc_sys += @s pc_points
execute as @a[scores={pc_col=4}] run scoreboard players operation #c4_pts pc_sys += @s pc_points

scoreboard players set #best_col pc_sys 0
scoreboard players set #best_col_pts pc_sys 0
execute if score #c1_pts pc_sys > #best_col_pts pc_sys run scoreboard players set #best_col pc_sys 1
execute if score #c1_pts pc_sys > #best_col_pts pc_sys run scoreboard players operation #best_col_pts pc_sys = #c1_pts pc_sys
execute if score #c2_pts pc_sys > #best_col_pts pc_sys run scoreboard players set #best_col pc_sys 2
execute if score #c2_pts pc_sys > #best_col_pts pc_sys run scoreboard players operation #best_col_pts pc_sys = #c2_pts pc_sys
execute if score #c3_pts pc_sys > #best_col_pts pc_sys run scoreboard players set #best_col pc_sys 3
execute if score #c3_pts pc_sys > #best_col_pts pc_sys run scoreboard players operation #best_col_pts pc_sys = #c3_pts pc_sys
execute if score #c4_pts pc_sys > #best_col_pts pc_sys run scoreboard players set #best_col pc_sys 4
execute if score #c4_pts pc_sys > #best_col_pts pc_sys run scoreboard players operation #best_col_pts pc_sys = #c4_pts pc_sys

execute as @a at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1.0 0.9
title @a times 10 90 20
title @a title {text:"🏆 ФИНАЛ СЕЗОНА!",color:"gold",bold:true}
title @a subtitle {text:"Зал Славы Судного Цикла",color:"yellow"}

tellraw @a {text:"================================================",color:"gold",bold:true}
tellraw @a {text:"🏆 ЗАЛ СЛАВЫ СЕЗОНА «СУДНЫЙ ЦИКЛ»",color:"gold",bold:true}
execute as @a if score @s pc_points = #aw_auth pc_sys run tellraw @a ["",{text:"👑 Главный Авторитет: ",color:"yellow",bold:true},{selector:"@s",color:"white",bold:true},{text:" (",color:"gray"},{score:{name:"@s",objective:"pc_points"},color:"green"},{text:" ОВ)",color:"gray"}]
execute if score #best_col pc_sys matches 1 run tellraw @a ["",{text:"🛡 Доминирующая Коалиция: ",color:"aqua",bold:true},{text:"[АЛЫЕ] (",color:"red",bold:true},{score:{name:"#best_col_pts",objective:"pc_sys"},color:"green"},{text:" ОВ)",color:"red"}]
execute if score #best_col pc_sys matches 2 run tellraw @a ["",{text:"🛡 Доминирующая Коалиция: ",color:"aqua",bold:true},{text:"[ШТОРМ] (",color:"aqua",bold:true},{score:{name:"#best_col_pts",objective:"pc_sys"},color:"green"},{text:" ОВ)",color:"aqua"}]
execute if score #best_col pc_sys matches 3 run tellraw @a ["",{text:"🛡 Доминирующая Коалиция: ",color:"aqua",bold:true},{text:"[ОРДЕН] (",color:"gold",bold:true},{score:{name:"#best_col_pts",objective:"pc_sys"},color:"green"},{text:" ОВ)",color:"gold"}]
execute if score #best_col pc_sys matches 4 run tellraw @a ["",{text:"🛡 Доминирующая Коалиция: ",color:"aqua",bold:true},{text:"[ТЕНЬ] (",color:"dark_purple",bold:true},{score:{name:"#best_col_pts",objective:"pc_sys"},color:"green"},{text:" ОВ)",color:"dark_purple"}]
execute as @a if score @s pc_bounties = #aw_merc pc_sys run tellraw @a ["",{text:"💀 Лучший Наёмник: ",color:"red",bold:true},{selector:"@s",color:"white",bold:true},{text:" (",color:"gray"},{score:{name:"@s",objective:"pc_bounties"},color:"gold"},{text:" закрытых Bounty)",color:"gray"}]
execute as @a if score @s pc_sabotages = #aw_shad pc_sys run tellraw @a ["",{text:"🦊 Тень Перемирия: ",color:"light_purple",bold:true},{selector:"@s",color:"white",bold:true},{text:" (",color:"gray"},{score:{name:"@s",objective:"pc_sabotages"},color:"yellow"},{text:" диверсий)",color:"gray"}]
execute as @a if score @s pc_chaos_idx = #aw_chaos pc_sys run tellraw @a ["",{text:"💥 Король Хаоса: ",color:"dark_red",bold:true},{selector:"@s",color:"white",bold:true},{text:" (индекс хаоса: ",color:"gray"},{score:{name:"@s",objective:"pc_chaos_idx"},color:"red"},{text:")",color:"gray"}]
tellraw @a {text:"================================================",color:"gold",bold:true}
