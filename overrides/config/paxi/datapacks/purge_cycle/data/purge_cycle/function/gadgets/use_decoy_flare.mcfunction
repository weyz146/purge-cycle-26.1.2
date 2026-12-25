# ============================================================================
# gadgets/use_decoy_flare.mcfunction — Подставной маяк-приманка на 15 сек
# ============================================================================

advancement revoke @s only purge_cycle:internal/use_decoy_flare
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["pc_decoy","pc_dc_new"]}
scoreboard players set @e[type=minecraft:marker,tag=pc_dc_new,limit=1] pc_sys 15
tag @e[type=minecraft:marker,tag=pc_dc_new] remove pc_dc_new

execute at @s run playsound minecraft:entity.firework_rocket.launch master @a ~ ~ ~ 1.2 0.9
title @s actionbar {text:"🔥 Подставной маяк установлен на 15 сек! Уходите в засаду!",color:"gold"}
