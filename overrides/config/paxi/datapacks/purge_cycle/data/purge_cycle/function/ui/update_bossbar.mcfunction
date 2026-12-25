# ============================================================================
# ui/update_bossbar.mcfunction — Обновление боссбара фаз с MM:SS
# ============================================================================

scoreboard players operation #min pc_sys = #timer pc_sys
scoreboard players operation #min pc_sys /= #c60 pc_sys
scoreboard players operation #sec pc_sys = #timer pc_sys
scoreboard players operation #sec pc_sys %= #c60 pc_sys

bossbar set purge_cycle:phase_bar players @a
execute store result bossbar purge_cycle:phase_bar value run scoreboard players get #timer pc_sys

# --- Фаза Перемирие ---
execute if score #phase pc_sys matches 0 store result bossbar purge_cycle:phase_bar max run scoreboard players get #peace_sec pc_sys

execute if score #phase pc_sys matches 0 if score #paused pc_sys matches 1 run bossbar set purge_cycle:phase_bar color white
execute if score #phase pc_sys matches 0 if score #paused pc_sys matches 1 run bossbar set purge_cycle:phase_bar name ["",{text:"⏸ ПЕРЕМИРИЕ (ПАУЗА) | Цикл #",color:"white",bold:true},{score:{name:"#cycle",objective:"pc_sys"},color:"yellow",bold:true}]

execute if score #phase pc_sys matches 0 if score #paused pc_sys matches 0 if score #waiting pc_sys matches 1 run bossbar set purge_cycle:phase_bar color yellow
execute if score #phase pc_sys matches 0 if score #paused pc_sys matches 0 if score #waiting pc_sys matches 1 run bossbar set purge_cycle:phase_bar name ["",{text:"⏳ Ожидание игроков для Судной ночи (",color:"yellow",bold:true},{score:{name:"#online",objective:"pc_sys"},color:"white",bold:true},{text:"/",color:"gray"},{score:{name:"#min_players",objective:"pc_sys"},color:"white",bold:true},{text:")...",color:"yellow",bold:true}]

execute if score #phase pc_sys matches 0 if score #paused pc_sys matches 0 if score #waiting pc_sys matches 0 if score #warned pc_sys matches 0 run bossbar set purge_cycle:phase_bar color green
execute if score #phase pc_sys matches 0 if score #paused pc_sys matches 0 if score #waiting pc_sys matches 0 if score #warned pc_sys matches 0 if score #sec pc_sys matches ..9 run bossbar set purge_cycle:phase_bar name ["",{text:"🕊 Перемирие (Цикл #",color:"green",bold:true},{score:{name:"#cycle",objective:"pc_sys"},color:"green",bold:true},{text:") | До Судной ночи: ",color:"green",bold:true},{score:{name:"#min",objective:"pc_sys"},color:"white",bold:true},{text:":0",color:"white",bold:true},{score:{name:"#sec",objective:"pc_sys"},color:"white",bold:true}]
execute if score #phase pc_sys matches 0 if score #paused pc_sys matches 0 if score #waiting pc_sys matches 0 if score #warned pc_sys matches 0 if score #sec pc_sys matches 10.. run bossbar set purge_cycle:phase_bar name ["",{text:"🕊 Перемирие (Цикл #",color:"green",bold:true},{score:{name:"#cycle",objective:"pc_sys"},color:"green",bold:true},{text:") | До Судной ночи: ",color:"green",bold:true},{score:{name:"#min",objective:"pc_sys"},color:"white",bold:true},{text:":",color:"white",bold:true},{score:{name:"#sec",objective:"pc_sys"},color:"white",bold:true}]

execute if score #phase pc_sys matches 0 if score #paused pc_sys matches 0 if score #waiting pc_sys matches 0 if score #warned pc_sys matches 1 run bossbar set purge_cycle:phase_bar color yellow
execute if score #phase pc_sys matches 0 if score #paused pc_sys matches 0 if score #waiting pc_sys matches 0 if score #warned pc_sys matches 1 if score #sec pc_sys matches ..9 run bossbar set purge_cycle:phase_bar name ["",{text:"⚠ СКОРО СУДНАЯ НОЧЬ! Осталось: ",color:"yellow",bold:true},{score:{name:"#min",objective:"pc_sys"},color:"red",bold:true},{text:":0",color:"red",bold:true},{score:{name:"#sec",objective:"pc_sys"},color:"red",bold:true}]
execute if score #phase pc_sys matches 0 if score #paused pc_sys matches 0 if score #waiting pc_sys matches 0 if score #warned pc_sys matches 1 if score #sec pc_sys matches 10.. run bossbar set purge_cycle:phase_bar name ["",{text:"⚠ СКОРО СУДНАЯ НОЧЬ! Осталось: ",color:"yellow",bold:true},{score:{name:"#min",objective:"pc_sys"},color:"red",bold:true},{text:":",color:"red",bold:true},{score:{name:"#sec",objective:"pc_sys"},color:"red",bold:true}]

# --- Фаза Судная ночь ---
execute if score #phase pc_sys matches 1 store result bossbar purge_cycle:phase_bar max run scoreboard players get #purge_sec pc_sys
execute if score #phase pc_sys matches 1 if score #armageddon pc_sys matches 0 run bossbar set purge_cycle:phase_bar color red
execute if score #phase pc_sys matches 1 if score #armageddon pc_sys matches 1 run bossbar set purge_cycle:phase_bar color purple

execute if score #phase pc_sys matches 1 if score #sec pc_sys matches ..9 run bossbar set purge_cycle:phase_bar name ["",{text:"⚔ СУДНАЯ НОЧЬ #",color:"red",bold:true},{score:{name:"#cycle",objective:"pc_sys"},color:"gold",bold:true},{text:" | Осталось: ",color:"red",bold:true},{score:{name:"#min",objective:"pc_sys"},color:"white",bold:true},{text:":0",color:"white",bold:true},{score:{name:"#sec",objective:"pc_sys"},color:"white",bold:true}]
execute if score #phase pc_sys matches 1 if score #sec pc_sys matches 10.. run bossbar set purge_cycle:phase_bar name ["",{text:"⚔ СУДНАЯ НОЧЬ #",color:"red",bold:true},{score:{name:"#cycle",objective:"pc_sys"},color:"gold",bold:true},{text:" | Осталось: ",color:"red",bold:true},{score:{name:"#min",objective:"pc_sys"},color:"white",bold:true},{text:":",color:"white",bold:true},{score:{name:"#sec",objective:"pc_sys"},color:"white",bold:true}]
