# Выбор цели заказа и показ кнопок суммы (обычный и анонимный +2 алм. налог)
scoreboard players operation @s pc_bounty_sel = #bv pc_sys
scoreboard players remove @s pc_bounty_sel 100

tellraw @s {text:"---------- Выберите размер заказа (алмазы из инвентаря) ----------",color:"gold"}
tellraw @s ["",{text:"Открыто:   ",color:"gray"},{text:"[+4 алм.]",color:"aqua",bold:true,click_event:{action:"run_command",command:"/trigger bounty set 204"}},{text:"  "},{text:"[+8 алм.]",color:"aqua",bold:true,click_event:{action:"run_command",command:"/trigger bounty set 208"}},{text:"  "},{text:"[+16 алм.]",color:"aqua",bold:true,click_event:{action:"run_command",command:"/trigger bounty set 216"}}]
tellraw @s ["",{text:"Анонимно:  ",color:"gray"},{text:"[+4 (цена 6)]",color:"light_purple",bold:true,click_event:{action:"run_command",command:"/trigger bounty set 304"}},{text:"  "},{text:"[+8 (цена 10)]",color:"light_purple",bold:true,click_event:{action:"run_command",command:"/trigger bounty set 308"}},{text:"  "},{text:"[+16 (цена 18)]",color:"light_purple",bold:true,click_event:{action:"run_command",command:"/trigger bounty set 316"}}]
tellraw @s ["",{text:"[← Назад к доске]",color:"yellow",click_event:{action:"run_command",command:"/trigger bounty"}}]
