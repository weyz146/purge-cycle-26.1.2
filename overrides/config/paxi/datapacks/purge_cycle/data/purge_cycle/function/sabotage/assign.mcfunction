# Выдача новой тайной диверсии (только в Перемирие, макс. 2 в час, цель не союзник!)
execute unless score #phase pc_sys matches 0 run tellraw @s {text:"[ДИВЕРСИЯ] Тайные диверсии доступны только в Перемирие!",color:"red"}
execute unless score #phase pc_sys matches 0 run return 0

execute if score @s pc_contract matches 1.. run function purge_cycle:sabotage/print_active
execute if score @s pc_contract matches 1.. run return 0

execute if score @s pc_cskip_cd matches 1.. run tellraw @s ["",{text:"[ДИВЕРСИЯ] Подождите ещё ",color:"red"},{score:{name:"@s",objective:"pc_cskip_cd"},color:"yellow"},{text:" сек после отмены задания.",color:"red"}]
execute if score @s pc_cskip_cd matches 1.. run return 0

execute if score @s pc_chour_cnt matches 2.. run tellraw @s {text:"[ДИВЕРСИЯ] Достигнут лимит: макс. 2 выполненные диверсии в час!",color:"red"}
execute if score @s pc_chour_cnt matches 2.. run return 0

# Ищем случайную онлайн-цель (не сам, не союзник; по возможности не прошлую цель)
scoreboard players operation #my_id pc_sys = @s pc_id
scoreboard players operation #my_col pc_sys = @s pc_col
scoreboard players operation #last_t pc_sys = @s pc_clast_target
scoreboard players set #picked_id pc_sys 0

execute as @a[sort=random] unless score @s pc_id = #my_id pc_sys run function purge_cycle:sabotage/try_pick_fresh
execute if score #picked_id pc_sys matches 0 as @a[sort=random] unless score @s pc_id = #my_id pc_sys run function purge_cycle:sabotage/try_pick_any

execute if score #picked_id pc_sys matches 0 run tellraw @s {text:"[ДИВЕРСИЯ] Сейчас нет онлайн-целей из других коалиций/одиночек.",color:"gray"}
execute if score #picked_id pc_sys matches 0 run return 0

scoreboard players operation @s pc_ctarget = #picked_id pc_sys
execute store result score @s pc_contract run random value 1..5
scoreboard players set @s pc_cprog 0
scoreboard players set @s pc_auto_offer 1500

# Если выпал «Гнилой сюрприз» (#5) — выдаём Улику саботажа
execute if score @s pc_contract matches 5 run function purge_cycle:items/give_evidence

execute at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.4
tellraw @s {text:"================================================",color:"dark_gray"}
tellraw @s {text:"🕵 НОВАЯ ТАЙНАЯ ДИВЕРСИЯ ПОЛУЧЕНА!",color:"light_purple",bold:true}
function purge_cycle:sabotage/print_active
tellraw @s {text:"================================================",color:"dark_gray"}
