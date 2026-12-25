function purge_cycle:sabotage/check_near_25
execute if score #near_ok pc_sys matches 1 run scoreboard players set #ev_claimed pc_sys 1
execute if score #near_ok pc_sys matches 1 run function purge_cycle:sabotage/complete
