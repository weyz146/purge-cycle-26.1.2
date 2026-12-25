scoreboard players set #ev_claimed pc_sys 0
execute as @a[distance=..8,scores={pc_contract=5}] at @s run function purge_cycle:sabotage/eval_evidence_player
execute if score #ev_claimed pc_sys matches 1 run tag @s add pc_ev_done
