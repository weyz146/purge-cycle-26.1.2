# Открытие Доски Заказов Bounty (кликабельный список целей!)
tag @s add pc_bviewer
scoreboard players operation #viewer_col pc_sys = @s pc_col
scoreboard players operation #viewer_id pc_sys = @s pc_id

tellraw @s {text:"========== 💀 ДОСКА ЗАКАЗОВ (BOUNTY) ==========",color:"red",bold:true}
tellraw @s {text:"Нажми [Заказать] рядом с врагом, чтобы повесить награду в алмазах:",color:"gray"}

execute as @a run function purge_cycle:bounty/print_target_row

tellraw @s ["",{text:"[← Назад в меню]",color:"yellow",click_event:{action:"run_command",command:"/trigger menu"}}]
tag @s remove pc_bviewer
