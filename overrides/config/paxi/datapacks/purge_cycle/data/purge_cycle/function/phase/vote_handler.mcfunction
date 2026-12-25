# ============================================================================
# phase/vote_handler.mcfunction — Выбор модификатора Топ-1 (/trigger vote set 1..3)
# ============================================================================

scoreboard players operation #v pc_sys = @s vote
scoreboard players set @s vote 0

execute unless score #phase pc_sys matches 0 run tellraw @s {text:"Голосовать за модификатор можно только за 10 мин до Судной ночи!",color:"red"}
execute unless score #phase pc_sys matches 0 run return 0
execute unless score #warned pc_sys matches 1 run tellraw @s {text:"Голосование откроется за 10 минут до начала Судной ночи!",color:"red"}
execute unless score #warned pc_sys matches 1 run return 0
execute unless score @s pc_id = #boss_id pc_sys run tellraw @s {text:"Выбирать модификатор ночи может только Топ-1 сезона [БОСС]!",color:"red"}
execute unless score @s pc_id = #boss_id pc_sys run return 0

execute if score #v pc_sys matches 1 run scoreboard players operation #voted_mod pc_sys = #vote_opt1 pc_sys
execute if score #v pc_sys matches 2 run scoreboard players operation #voted_mod pc_sys = #vote_opt2 pc_sys
execute if score #v pc_sys matches 3 run scoreboard players operation #voted_mod pc_sys = #vote_opt3 pc_sys

execute if score #v pc_sys matches 1..3 run tellraw @a ["",{text:"👑 [УКАЗ БОССА] ",color:"gold",bold:true},{selector:"@s",color:"yellow"},{text:" утвердил модификатор грядущей Судной ночи!",color:"white"}]
