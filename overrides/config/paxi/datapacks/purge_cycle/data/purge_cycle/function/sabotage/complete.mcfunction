# Завершение тайной диверсии (+25/+35 ОВ, +3 ЧР, ×1.25 Наёмникам!)
scoreboard players set #spts pc_sys 25
execute if score @s pc_contract matches 3..4 run scoreboard players set #spts pc_sys 35
scoreboard players set #stoks pc_sys 3

# Бонус Наёмника (+25%)
execute if score @s pc_col matches 0 run scoreboard players operation #spts pc_sys *= #c125 pc_sys
execute if score @s pc_col matches 0 run scoreboard players operation #spts pc_sys /= #c100 pc_sys
execute if score @s pc_col matches 0 run scoreboard players set #stoks pc_sys 4

scoreboard players operation @s pc_clast_target = @s pc_ctarget
scoreboard players set @s pc_contract 0
scoreboard players set @s pc_cprog 0
scoreboard players add @s pc_sabotages 1
scoreboard players add @s pc_chour_cnt 1
scoreboard players operation @s pc_points += #spts pc_sys
scoreboard players operation @s pc_tokens += #stoks pc_sys
advancement grant @s only purge_cycle:first_sabotage

execute at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.8 1.3
tellraw @s ["",{text:"🕵 [ДИВЕРСИЯ ВЫПОЛНЕНА!] Награда: +",color:"light_purple",bold:true},{score:{name:"#spts",objective:"pc_sys"},color:"green",bold:true},{text:" ОВ | +",color:"gray"},{score:{name:"#stoks",objective:"pc_sys"},color:"light_purple",bold:true},{text:" ЧР! ",color:"light_purple"},{text:"[Чёрный рынок]",color:"yellow",bold:true,click_event:{action:"run_command",command:"/trigger market"}}]
