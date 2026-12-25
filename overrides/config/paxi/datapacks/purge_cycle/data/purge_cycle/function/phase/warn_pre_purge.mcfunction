# ============================================================================
# phase/warn_pre_purge.mcfunction — Сирена за 10 мин + выбор модификатора Топ-1
# ============================================================================

scoreboard players set #warned pc_sys 1
scoreboard players set #voted_mod pc_sys 0

# Выбираем 3 разных случайных модификатора (1..8)
execute store result score #vote_opt1 pc_sys run random value 1..8
execute store result score #vote_opt2 pc_sys run random value 1..8
execute if score #vote_opt2 pc_sys = #vote_opt1 pc_sys run scoreboard players add #vote_opt2 pc_sys 1
execute if score #vote_opt2 pc_sys matches 9.. run scoreboard players set #vote_opt2 pc_sys 1
execute store result score #vote_opt3 pc_sys run random value 1..8
execute if score #vote_opt3 pc_sys = #vote_opt1 pc_sys run scoreboard players add #vote_opt3 pc_sys 1
execute if score #vote_opt3 pc_sys matches 9.. run scoreboard players set #vote_opt3 pc_sys 1
execute if score #vote_opt3 pc_sys = #vote_opt2 pc_sys run scoreboard players add #vote_opt3 pc_sys 1
execute if score #vote_opt3 pc_sys matches 9.. run scoreboard players set #vote_opt3 pc_sys 1

execute as @a at @s run playsound minecraft:event.raid.horn master @s ~ ~ ~ 1.0 0.85
title @a times 10 70 20
title @a title {text:"⚠ СКОРО СУДНАЯ НОЧЬ!",color:"gold",bold:true}
title @a subtitle {text:"До начала хаоса 10 минут — готовься к бою!",color:"yellow"}

tellraw @a {text:"================================================",color:"dark_gray"}
tellraw @a ["",{text:"⚠ СИРЕНА! ",color:"yellow",bold:true},{text:"До Судной ночи осталось 10 минут!",color:"red",bold:true}]
tellraw @a {text:"• Проверьте броню, Эндер-сундук и защиту Сердца Коалиции.",color:"gray"}
tellraw @a {text:"• Хосту: сейчас удобно сделать бэкап мира, если нужно!",color:"gray"}
tellraw @a {text:"================================================",color:"dark_gray"}

# Шлём Топ-1 (БОСС) кликабельный выбор модификатора
function purge_cycle:coalition/refresh_teams
execute as @a if score @s pc_id = #boss_id pc_sys if score #boss_pts pc_sys matches 1.. run function purge_cycle:phase/send_boss_vote
