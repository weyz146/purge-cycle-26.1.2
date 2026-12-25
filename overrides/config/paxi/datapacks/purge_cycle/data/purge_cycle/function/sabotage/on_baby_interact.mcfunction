# Диверсия #4: «Крошечное нашествие (26.1)» — Бирка / Золотой одуванчик на детёныше рядом с целью
advancement revoke @s only purge_cycle:internal/on_baby_interact
execute unless score #phase pc_sys matches 0 run return 0
execute unless score @s pc_contract matches 4 run return 0

execute at @s run function purge_cycle:sabotage/check_near_28
execute if score #near_ok pc_sys matches 1 run function purge_cycle:sabotage/complete
