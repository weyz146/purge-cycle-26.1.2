# Выплата алмазов Bounty и бонусных ОВ/ЧР убийце (@s)
scoreboard players set @a[tag=pc_victim_now,limit=1] pc_bounty 0
scoreboard players set @a[tag=pc_victim_now,limit=1] pc_pub_bounty 0

# Выдаём алмазы через макрос
execute store result storage purge_cycle:tmp amount int 1 run scoreboard players get #btot pc_sys
function purge_cycle:items/give_diamonds_macro with storage purge_cycle:tmp

# Расчёт бонусных ОВ: 50 + (алмазы * 1.5) + 80 если Враг народа; ×1.5 в Сезоне Охоты; ×1.25 для Наёмника!
scoreboard players set #bpts pc_sys 50
scoreboard players operation #bbonus pc_sys = #btot pc_sys
scoreboard players operation #bbonus pc_sys *= #c15 pc_sys
scoreboard players operation #bbonus pc_sys /= #c10 pc_sys
scoreboard players operation #bpts pc_sys += #bbonus pc_sys
execute if score #bpub pc_sys matches 1.. run scoreboard players add #bpts pc_sys 80
execute if score #modifier pc_sys matches 3 run scoreboard players operation #bpts pc_sys *= #c150 pc_sys
execute if score #modifier pc_sys matches 3 run scoreboard players operation #bpts pc_sys /= #c100 pc_sys

scoreboard players set #btoks pc_sys 4
execute if score @s pc_col matches 0 run scoreboard players operation #bpts pc_sys *= #c125 pc_sys
execute if score @s pc_col matches 0 run scoreboard players operation #bpts pc_sys /= #c100 pc_sys
execute if score @s pc_col matches 0 run scoreboard players set #btoks pc_sys 5

scoreboard players operation @s pc_points += #bpts pc_sys
scoreboard players operation @s pc_tokens += #btoks pc_sys
scoreboard players add @s pc_bounties 1
scoreboard players add #night_bounties pc_sys 1
advancement grant @s only purge_cycle:claim_bounty

tellraw @s ["",{text:"💀 [BOUNTY ВЫПОЛНЕН] Награда: ",color:"gold",bold:true},{score:{name:"#btot",objective:"pc_sys"},color:"aqua",bold:true},{text:" алм. | +",color:"gray"},{score:{name:"#bpts",objective:"pc_sys"},color:"green",bold:true},{text:" ОВ | +",color:"gray"},{score:{name:"#btoks",objective:"pc_sys"},color:"light_purple",bold:true},{text:" ЧР!",color:"light_purple"}]
execute unless score #modifier pc_sys matches 2 run tellraw @a ["",{text:"💀 [BOUNTY ЗАКРЫТ] ",color:"gold",bold:true},{selector:"@s",color:"yellow"},{text:" закрыл заказ на ",color:"white"},{selector:"@a[tag=pc_victim_now,limit=1]",color:"red"},{text:" (",color:"gray"},{score:{name:"#btot",objective:"pc_sys"},color:"aqua"},{text:" алм.)!",color:"gray"}]
execute if score #modifier pc_sys matches 2 run tellraw @a ["",{text:"💀 [BOUNTY ЗАКРЫТ] ",color:"gold",bold:true},{text:"Неизвестный наёмник закрыл заказ на ",color:"white"},{score:{name:"#btot",objective:"pc_sys"},color:"aqua"},{text:" алм.!",color:"aqua"}]
