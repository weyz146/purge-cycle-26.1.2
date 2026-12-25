# Меню статуса тайных диверсий
tellraw @s {text:"========== 🕵 ТАЙНЫЕ ДИВЕРСИИ (ПЕРЕМИРИЕ) ==========",color:"yellow",bold:true}
execute if score @s pc_contract matches 0 run tellraw @s {text:"У вас сейчас нет активной диверсии.",color:"gray"}
execute if score @s pc_contract matches 1.. run function purge_cycle:sabotage/print_active
tellraw @s ["",{text:"[📋 Взять диверсию]",color:"green",bold:true,click_event:{action:"run_command",command:"/trigger contract set 2"}},{text:"   "},{text:"[✖ Отменить (кд 10 мин)]",color:"red",click_event:{action:"run_command",command:"/trigger contract set 3"}},{text:"   "},{text:"[← Меню]",color:"yellow",click_event:{action:"run_command",command:"/trigger menu"}}]
