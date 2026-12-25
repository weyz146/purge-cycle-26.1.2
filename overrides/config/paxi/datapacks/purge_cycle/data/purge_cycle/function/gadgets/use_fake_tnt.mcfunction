# ============================================================================
# gadgets/use_fake_tnt.mcfunction — Запуск Фейк-динамита (3 сек шипение -> бабах)
# ============================================================================

advancement revoke @s only purge_cycle:internal/use_fake_tnt
execute at @s run summon minecraft:marker ~ ~0.2 ~ {Tags:["pc_fake_tnt","pc_ft_new"]}
scoreboard players set @e[type=minecraft:marker,tag=pc_ft_new,limit=1] pc_sys 3
scoreboard players operation @e[type=minecraft:marker,tag=pc_ft_new,limit=1] pc_id = @s pc_id
tag @e[type=minecraft:marker,tag=pc_ft_new] remove pc_ft_new

execute at @s run playsound minecraft:entity.tnt.primed master @a ~ ~ ~ 1.2 1.0
title @s actionbar {text:"💣 Фейк-динамит подожжён! (3 сек...)",color:"red"}
