# Проведение списания алмазов и зачисление Bounty на выбранную цель
execute unless score @s pc_bounty_sel matches 1.. run tellraw @s {text:"Сначала выберите цель в /trigger bounty!",color:"red"}
execute unless score @s pc_bounty_sel matches 1.. run return 0

# Считаем алмазы у заказчика
execute store result score #has_dia pc_sys run clear @s minecraft:diamond 0
execute if score #has_dia pc_sys < #bcost pc_sys run tellraw @s ["",{text:"Недостаточно алмазов! Нужно ",color:"red"},{score:{name:"#bcost",objective:"pc_sys"},color:"aqua",bold:true},{text:" алм. (у вас ",color:"red"},{score:{name:"#has_dia",objective:"pc_sys"},color:"white"},{text:").",color:"red"}]
execute if score #has_dia pc_sys < #bcost pc_sys run return 0

# Ищем цель по pc_id
scoreboard players operation #tid pc_sys = @s pc_bounty_sel
scoreboard players operation #ocol pc_sys = @s pc_col
scoreboard players operation #oid pc_sys = @s pc_id
scoreboard players set #found_t pc_sys 0
tag @s add pc_orderer

execute as @a if score @s pc_id = #tid pc_sys run function purge_cycle:bounty/apply_to_target
tag @s remove pc_orderer

execute if score #found_t pc_sys matches 0 run tellraw @s {text:"Цель не в сети или является вашим союзником!",color:"red"}
