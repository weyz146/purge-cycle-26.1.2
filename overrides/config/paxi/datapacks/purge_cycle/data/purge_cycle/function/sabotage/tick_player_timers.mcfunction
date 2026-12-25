# Секундный тик игрока: сброс часового лимита, авто-предложение и «Тень на хвосте»
scoreboard players remove @s pc_chour_reset 1
execute if score @s pc_chour_reset matches ..0 run scoreboard players set @s pc_chour_cnt 0
execute if score @s pc_chour_reset matches ..0 run scoreboard players set @s pc_chour_reset 3600

# Авто-выдача новой диверсии раз в 25 мин в Перемирие (если онлайн >= 2)
execute if score #phase pc_sys matches 0 if score #online pc_sys matches 2.. if score @s pc_contract matches 0 if score @s pc_cskip_cd matches 0 if score @s pc_chour_cnt matches ..1 run scoreboard players remove @s pc_auto_offer 1
execute if score #phase pc_sys matches 0 if score #online pc_sys matches 2.. if score @s pc_contract matches 0 if score @s pc_cskip_cd matches 0 if score @s pc_chour_cnt matches ..1 if score @s pc_auto_offer matches ..0 run function purge_cycle:sabotage/assign

# Диверсия #3 «Тень на хвосте»: 25 сек в радиусе 18 бл. от цели
execute if score #phase pc_sys matches 0 if score @s pc_contract matches 3 at @s run function purge_cycle:sabotage/tick_shadow
