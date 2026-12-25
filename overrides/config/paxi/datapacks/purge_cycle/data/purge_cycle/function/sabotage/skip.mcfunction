# Отмена активной диверсии (кулдаун 10 мин)
execute if score @s pc_contract matches 0 run tellraw @s {text:"У вас нет активной диверсии.",color:"gray"}
execute if score @s pc_contract matches 0 run return 0

scoreboard players set @s pc_contract 0
scoreboard players set @s pc_cprog 0
scoreboard players set @s pc_cskip_cd 600
tellraw @s {text:"[ДИВЕРСИЯ] Задание отменено. Новое можно взять через 10 минут.",color:"yellow"}
