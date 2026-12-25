# Захват Сундука раздора первым игроком, открывшим сундук рядом с маркером
scoreboard players set @s pc_open_chest 0
execute if entity @e[type=minecraft:marker,tag=pc_airdrop_unclaimed,distance=..6] run function purge_cycle:phase/claim_airdrop
