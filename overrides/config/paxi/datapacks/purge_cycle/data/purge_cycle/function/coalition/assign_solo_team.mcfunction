# Одиночки: Предатель > БОСС (Топ-1) > Наёмник
scoreboard players set #assigned pc_sys 0
execute if score @s pc_traitor >= #cycle pc_sys if score @s pc_traitor matches 0.. run team join pc_traitor @s
execute if score @s pc_traitor >= #cycle pc_sys if score @s pc_traitor matches 0.. run scoreboard players set #assigned pc_sys 1
execute if score #assigned pc_sys matches 0 if score @s pc_id = #boss_id pc_sys if score #boss_pts pc_sys matches 1.. run team join pc_boss @s
execute if score #assigned pc_sys matches 0 if score @s pc_id = #boss_id pc_sys if score #boss_pts pc_sys matches 1.. run scoreboard players set #assigned pc_sys 1
execute if score #assigned pc_sys matches 0 run team join pc_merc @s
